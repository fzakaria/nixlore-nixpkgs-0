From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder-tools: init at 0-unstable-2026-06-09
Date: Thu, 30 Jul 2026 16:44:45 +0000
Message-ID: <544735.c5133712087@nixpkgs.nixlore.dev>
In-Reply-To: <544735@nixpkgs.nixlore.dev>
References: <544735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544735#issuecomment-5133712087
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, I'd like to see testimony from someone (e.g. you) building and using the package "in practice" before merging. In the meantime, here's some minor feedback:

I was contributing to this project: https://github.com/ChrisDKN/Amethyst-Mod-Manager. In the flatpak directory, you can see I generated both the `pip` and `cargo` packages as [pypi-dependencies.yaml](https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/main/flatpak/pypi-dependencies.yaml) and [cargo-sources.json](https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/main/flatpak/cargo-sources.json) respectively.

I have quickly tested if each of the binaries were able to run (would quickly fail if they didn't import, but `pip` does have some extra runtime imports). Would be nice to have a way to verify the binaries do run without failing, but none of these are versioned.
