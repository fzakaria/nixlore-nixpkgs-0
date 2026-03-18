From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obdautodoctor: init at 5.1.8
Date: Wed, 18 Mar 2026 15:08:00 +0000
Message-ID: <500692.r3968332858@nixpkgs.nixlore.dev>
In-Reply-To: <500692@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692#pullrequestreview-3968332858
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost there! Please squash all of your commits into two commits, the first one adding you as maintainer, and the second one adding the package.

nit: Consider using `install` in place of `cp` when copying a single file.
