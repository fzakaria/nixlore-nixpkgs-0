From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/systemd: convert extraConfig to rfc 42
Date: Mon, 21 Jul 2025 04:49:08 +0000
Message-ID: <426692.r3036505301@nixpkgs.nixlore.dev>
In-Reply-To: <426692@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692#pullrequestreview-3036505301
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code LGTM. We might want a release note, though I think you could argue the `mkRemovedOptionModule` and `mkRenamedOptionModule` take care of migration instructions sufficiently on their own.

@emilazy had mentioned on matrix that `systemd.settings` could potentially be an attrset of sections, but given that there's only one valid section I think that would just needlessly obscure the option documentation.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
