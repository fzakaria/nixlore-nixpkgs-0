From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fresh-editor: add missing oniguruma to fix build
Date: Mon, 09 Nov 2026 17:10:14 +0000
Message-ID: <585026.c6746371408@nixpkgs.nixlore.dev>
In-Reply-To: <585026@nixpkgs.nixlore.dev>
References: <585026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585026#issuecomment-6746371408
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In addition, compared to [0.5.4](https://github.com/sinelaw/fresh/blob/v0.5.4/crates/fresh-editor/Cargo.toml#L75), the feature list in the [latest](https://github.com/sinelaw/fresh/blob/81e1ff435a428439492a4e52bac0a31634021963/crates/fresh-editor/Cargo.toml#L75) upstream has changed. However, making it opt-in will likely prevent maintainers from using the nixpkgs-update bot more often. Is this approach okay with you?

Sorry, I am not very good in rust, so I am not sure I follow what you mean.  I understood your comment as: Would you rather hardcode the enabled features in nix, creating manual work work if upstream changes the default enabled features, or just skip those tests?

In that case I would rather skip the offending self update tests. If there is a way to selectively disable self update without also hardcoding all the other defaults, that would be sweet though, but I have not looked into that either.
