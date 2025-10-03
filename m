From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: crashes upon trying to access a samba shared folder
Date: Fri, 03 Oct 2025 11:35:55 +0000
Message-ID: <448208.c3365359855@nixpkgs.nixlore.dev>
In-Reply-To: <448208@nixpkgs.nixlore.dev>
References: <448208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448208#issuecomment-3365359855
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon running it on a terminal, the following error got thrown: `kf.kio.core: Internal error: itemsInUse did not contain QUrl("smb://<USER>@<IP>/")` and Dolphin sent a `SIGSEGV`.
