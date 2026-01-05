From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxv: init at 0.1.2
Date: Mon, 05 Jan 2026 00:53:26 +0000
Message-ID: <476810.r3625267260@nixpkgs.nixlore.dev>
In-Reply-To: <476810@nixpkgs.nixlore.dev>
References: <476810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476810#pullrequestreview-3625267260
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/476810#issuecomment-3708602971)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...kgs-review/pr-476810-1]$ ./results/nxv-x86_64-linux/bin/nxv search fingerprintx
No package index found.
Would you like to download it now? [Y/n] y
Checking for updates...
Downloading full index...
Downloading [████████████████████████████████████████] 100.33 MiB/100.33 MiB (0s)                                                                                                                                  Decompressing [████████████████████████████████████████] 100.33 MiB/100.33 MiB                                                                                                                                     Downloading bloom filter...
Downloading [████████████████████████████████████████] 26.14 KiB/26.14 KiB (0s)                                                                                                                                    Index downloaded successfully.
┌──────────────┬─────────┬──────────────────────────────────────────┬────────────┬────────────────────────────────────────────────────────┐
│ Package      ┆ Version ┆ Commit                                   ┆ Date       ┆ Description                                            │
╞══════════════╪═════════╪══════════════════════════════════════════╪════════════╪════════════════════════════════════════════════════════╡
│ fingerprintx ┆ 1.1.14  ┆ 22e95fb3a1a0e1533fd5e4e22002f843f79249db ┆ 2025-06-12 ┆ Standalone utility for service discovery on open ports │
├╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤
│ fingerprintx ┆ 1.1.13  ┆ 8a70f1bb8d7436ea1b57656c90dc1766663eeac2 ┆ 2024-08-11 ┆ Standalone utility for service discovery on open ports │
├╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤
│ fingerprintx ┆ 1.1.12  ┆ cf4540c4e12d950fd84d1f83a8b4dfb4a6171081 ┆ 2023-12-26 ┆ Standalone utility for service discovery on open ports │
├╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤
│ fingerprintx ┆ 1.1.10  ┆ 295c4eef4191853e4e31be63b654fe553c2e0dc7 ┆ 2023-12-15 ┆ Standalone utility for service discovery on open ports │
├╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤
│ fingerprintx ┆ 1.1.9   ┆ b2dacdd60840ff5a178ce8e5dd553d5587cb7bdf ┆ 2023-10-13 ┆ Standalone utility for service discovery on open ports │
├╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌┼╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌┤
│ fingerprintx ┆ 1.1.8   ┆ f73acb5733244d0740c8181af30a58912427f5c6 ┆ 2023-05-04 ┆ Standalone utility for service discovery on open ports │
└──────────────┴─────────┴──────────────────────────────────────────┴────────────┴────────────────────────────────────────────────────────┘


```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
