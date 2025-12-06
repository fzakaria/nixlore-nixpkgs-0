From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make systemd-nspawn@.service optional
Date: Sat, 06 Dec 2025 23:44:22 +0000
Message-ID: <468325.r3548558962@nixpkgs.nixlore.dev>
In-Reply-To: <468325@nixpkgs.nixlore.dev>
References: <468325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468325#pullrequestreview-3548558962
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add `withNspawn` to the package passthru. Please do actually eval / test your changes.
