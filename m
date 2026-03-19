From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obdautodoctor: init at 5.1.8
Date: Thu, 19 Mar 2026 17:37:04 +0000
Message-ID: <500692.c4092025283@nixpkgs.nixlore.dev>
In-Reply-To: <500692@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692#issuecomment-4092025283
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code LGTM, but your commits are in the wrong order. The commit adding you to the maintainer list has to be first, because otherwise the package would fail to evaluate sincr that part isn't present.
