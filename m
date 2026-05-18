From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-tmpfiles-clean.service always fails because filesystem is mounted with noatime
Date: Mon, 18 May 2026 20:30:50 +0000
Message-ID: <520485.c4481852419@nixpkgs.nixlore.dev>
In-Reply-To: <520485@nixpkgs.nixlore.dev>
References: <520485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520485#issuecomment-4481852419
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this was merged upstream I'd be fine with applying this patch. It should just be accompanied by a comment that it should be removed on the next release.
