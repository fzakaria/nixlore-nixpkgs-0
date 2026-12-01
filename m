From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Darwin "Broken" packages
Date: Tue, 01 Dec 2026 07:09:42 +0000
Message-ID: <580596.c7303716395@nixpkgs.nixlore.dev>
In-Reply-To: <580596@nixpkgs.nixlore.dev>
References: <580596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580596#issuecomment-7303716395
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sarahec,

I audited the list against `master` (`b656a54ab7ae`, 2026-12-01 05:45 UTC) on `aarch64-darwin`. **51** of the listed packages are no longer marked `broken` on `aarch64-darwin` and have recent successful builds on Hydra (`nixpkgs/trunk`).

Also, since `x86_64-darwin` support has been dropped for 26.11, we no longer need to worry about `x86_64-darwin` breakage for this tracking issue.

Could you please update / strike through these in the issue description when you get a chance, so contributors don't duplicate effort?

51 packages already unbroken and building on Hydra (aarch64-darwin)
| Package | Hydra Build (`aarch64-darwin`) | Finished (UTC) |
| --- | --- | --- |
| `acme-dns` (`2.0.2`) | [#354466897](https://hydra.nixos.org/build/354466897) | 2026-11-28 04:08 UTC |
| `alcom` (`1.1.10`) | [#355800228](https://hydra.nixos.org/build/355800228) | 2026-11-29 06:08 UTC |
| `arrow-cpp` (`24.0.0`) | [#354469875](https://hydra.nixos.org/build/354469875) | 2026-11-28 04:44 UTC |
| `azurehound` (`3.1.3`) | [#354471822](https://hydra.nixos.org/build/354471822) | 2026-11-28 04:21 UTC |
| `barrage` (`1.0.8`) | [#354472039](https://hydra.nixos.org/build/354472039) | 2026-11-28 03:39 UTC |
| `bettercap` (`2.41.7`) | [#352352273](https://hydra.nixos.org/build/352352273) | 2026-11-11 16:19 UTC |
| `bigloo` (`4.7a`) | [#354473186](https://hydra.nixos.org/build/354473186) | 2026-11-28 03:54 UTC |
| `chrony` (`4.9`) | [#354479441](https://hydra.nixos.org/build/354479441) | 2026-11-28 04:20 UTC |
| `coan` (`6.0.1`) | [#354480202](https://hydra.nixos.org/build/354480202) | 2026-11-28 04:21 UTC |
| `cod` (`0.1.0`) | [#354480357](https://hydra.nixos.org/build/354480357) | 2026-11-28 03:54 UTC |
| `conceal` (`0.7.0`) | [#354480801](https://hydra.nixos.org/build/354480801) | 2026-11-28 04:06 UTC |
| `coturn` (`4.17.2`) | [#354481344](https://hydra.nixos.org/build/354481344) | 2026-11-28 03:39 UTC |
| `dapl` (`0.2.0+date=2021-10-16`) | [#354482375](https://hydra.nixos.org/build/354482375) | 2026-11-28 04:44 UTC |
| `dapl-native` (`0.2.0+date=2021-10-16`) | [#354482380](https://hydra.nixos.org/build/354482380) | 2026-11-28 04:45 UTC |
| `dnsmonster` (`1.2.5`) | [#354483937](https://hydra.nixos.org/build/354483937) | 2026-11-28 04:47 UTC |
| `element` (`1.0.1`) | [#354486002](https://hydra.nixos.org/build/354486002) | 2026-11-28 03:54 UTC |
| `enigma` (`1.30`) | [#354486553](https://hydra.nixos.org/build/354486553) | 2026-11-28 04:20 UTC |
| `evebox` (`0.18.2`) | [#354486849](https://hydra.nixos.org/build/354486849) | 2026-11-28 04:09 UTC |
| `fishPlugins.fzf` (`fishplugin-fzf-0.16.6-unstable-2021-05-12`) | [#355657083](https://hydra.nixos.org/build/355657083) | 2026-11-28 03:54 UTC |
| `fjo` (`0.3.5`) | [#354488403](https://hydra.nixos.org/build/354488403) | 2026-11-28 03:40 UTC |
| `flitter` (`1.1.5`) | [#354488641](https://hydra.nixos.org/build/354488641) | 2026-11-28 04:45 UTC |
| `geoclue2` (`geoclue-2.8.2`) | [#354490861](https://hydra.nixos.org/build/354490861) | 2026-11-28 04:43 UTC |
| `ghidra` (`12.2`) | [#355804120](https://hydra.nixos.org/build/355804120) | 2026-11-29 14:13 UTC |
| `git-chain` (`0-unstable-2025-03-25`) | [#352006963](https://hydra.nixos.org/build/352006963) | 2026-11-03 12:18 UTC |
| `git-instafix` (`0.2.7`) | [#352006964](https://hydra.nixos.org/build/352006964) | 2026-11-03 12:18 UTC |
| `gittyup` (`2.0.0`) | [#352371179](https://hydra.nixos.org/build/352371179) | 2026-11-11 16:01 UTC |
| `grit` (`0.3.0`) | [#354497954](https://hydra.nixos.org/build/354497954) | 2026-11-28 04:45 UTC |
| `inav-blackbox-tools` (`9.0.0`) | [#354527194](https://hydra.nixos.org/build/354527194) | 2026-11-28 04:43 UTC |
| `jp2a` (`1.3.3`) | [#354528818](https://hydra.nixos.org/build/354528818) | 2026-11-28 04:42 UTC |
| `jsign` (`7.5`) | [#355486831](https://hydra.nixos.org/build/355486831) | 2026-11-28 04:07 UTC |
| `kea` (`3.2.1`) | [#354530876](https://hydra.nixos.org/build/354530876) | 2026-11-28 04:21 UTC |
| `klog-rs` (`0.6.0`) | [#354531275](https://hydra.nixos.org/build/354531275) | 2026-11-28 04:43 UTC |
| `lc0` (`0.32.1`) | [#354532586](https://hydra.nixos.org/build/354532586) | 2026-11-28 04:45 UTC |
| `libfilezilla` (`0.59.0`) | [#354533753](https://hydra.nixos.org/build/354533753) | 2026-11-28 03:39 UTC |
| `libmpd` (`11.8.17`) | [#354534409](https://hydra.nixos.org/build/354534409) | 2026-11-28 03:52 UTC |
| `livedl` (`unstable-2021-05-16`) | [#354539639](https://hydra.nixos.org/build/354539639) | 2026-11-28 03:40 UTC |
| `magika-cli` (`1.1.0`) | [#354545434](https://hydra.nixos.org/build/354545434) | 2026-11-28 03:39 UTC |
| `mole` (`2.0.0`) | [#354547995](https://hydra.nixos.org/build/354547995) | 2026-11-28 03:39 UTC |
| `ntpd-rs` (`1.9.0`) | [#354552436](https://hydra.nixos.org/build/354552436) | 2026-11-28 04:20 UTC |
| `ocamlPackages.superbol-studio-oss` (`ocaml5.5.2-superbol-studio-oss-1.0.0`) | [#354556673](https://hydra.nixos.org/build/354556673) | 2026-11-28 04:21 UTC |
| `omorfi` (`0.9.9`) | [#354561586](https://hydra.nixos.org/build/354561586) | 2026-11-28 04:09 UTC |
| `pmars` (`0.9.5`) | [#354579460](https://hydra.nixos.org/build/354579460) | 2026-11-28 04:07 UTC |
| `pomodoro` (`0-unstable-2021-06-18`) | [#354579749](https://hydra.nixos.org/build/354579749) | 2026-11-28 04:06 UTC |
| `rsop` (`0.12.0`) | [#354654165](https://hydra.nixos.org/build/354654165) | 2026-11-28 03:39 UTC |
| `sbcl` (`2.6.9`) | [#354658885](https://hydra.nixos.org/build/354658885) | 2026-11-28 04:43 UTC |
| `slepc` (`3.25.2`) | [#354662004](https://hydra.nixos.org/build/354662004) | 2026-11-25 06:53 UTC |
| `supertuxkart` (`1.5`) | [#355699181](https://hydra.nixos.org/build/355699181) | 2026-11-28 17:29 UTC |
| `swt` (`4.41`) | [#354664907](https://hydra.nixos.org/build/354664907) | 2026-11-28 04:45 UTC |
| `telepathy-mission-control` (`5.16.6`) | [#354665949](https://hydra.nixos.org/build/354665949) | 2026-11-28 04:09 UTC |
| `unison` (`2.54.0`) | [#354676272](https://hydra.nixos.org/build/354676272) | 2026-11-28 04:42 UTC |
| `ytui-music` (`2.0.0-rc1-unstable-2025-03-03`) | [#355816114](https://hydra.nixos.org/build/355816114) | 2026-11-29 23:53 UTC |
