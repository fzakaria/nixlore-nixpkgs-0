From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsteam_api: init at 1.65
Date: Thu, 19 Nov 2026 02:51:27 +0000
Message-ID: <502080.c6998191124@nixpkgs.nixlore.dev>
In-Reply-To: <502080@nixpkgs.nixlore.dev>
References: <502080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502080#issuecomment-6998191124
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the upstream may update a release without changing the version. Currently upstream v1.65 differs from the v1.65 tag from my mirror. There is no good way to handle this other than manually triggering redownloading in the workflow of my mirror. I'll update the hash after I do that.
