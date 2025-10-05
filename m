From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reimplement systemd environment
Date: Sun, 05 Oct 2025 13:02:22 +0000
Message-ID: <447729.c3369043762@nixpkgs.nixlore.dev>
In-Reply-To: <447729@nixpkgs.nixlore.dev>
References: <447729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447729#issuecomment-3369043762
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I noticed that for systemd initrd we reimplement these options slightly differently. Do we somehow wanna unify the RFC42-style options between initrd and non-initrd? (Perhaps in a new PR)
