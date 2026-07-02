From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.8.4 -> 2.8.5
Date: Thu, 02 Jul 2026 06:59:57 +0000
Message-ID: <537685.c4863031230@nixpkgs.nixlore.dev>
In-Reply-To: <537685@nixpkgs.nixlore.dev>
References: <537685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537685#issuecomment-4863031230
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems as updating indilib to https://github.com/indilib/indi-3rdparty/releases/tag/v2.2.3.1 fixes it, not sure if I want to extend the scope of the pr.
```
┏━ Dependency Graph:
 ⋮
┃ │  ┌─ ⏵ indi-3rdparty-libfishcamp-2.2.3.1 (installCheckPhase) ⏱ 1m18s
┃ ├─ ⏵ indi-3rdparty-indi-fishcamp-2.2.3.1 (installCheckPhase) ⏱ 1m1s
┃ │  ┌─ ⏵ indi-3rdparty-libatik-2.2.3.1 (installCheckPhase) ⏱ 1m20s
┃ ├─ ⏵ indi-3rdparty-indi-atik-2.2.3.1 (installCheckPhase) ⏱ 1m3s
┃ │  ┌─ ⏵ indi-3rdparty-libastroasis-2.2.3.1 (installCheckPhase) ⏱ 1m23s
┃ ├─ ⏵ indi-3rdparty-indi-astroasis-2.2.3.1 (installCheckPhase) ⏱ 1m6s
┃ │  ┌─ ⏵ indi-3rdparty-libasi-2.2.3.1 (installCheckPhase) ⏱ 1m23s
┃ ├─ ⏵ indi-3rdparty-indi-asi-2.2.3.1 (installCheckPhase) ⏱ 1m7s
┃ ├─ ⏵ indi-3rdparty-indi-weewx-json-2.2.3.1 (installCheckPhase) ⏱ 1m27s
┃ ├─ ⏵ indi-3rdparty-indi-webcam-2.2.3.1 (installCheckPhase) ⏱ 1m29s
┃ ├─ ⏵ indi-3rdparty-indi-talon6-2.2.3.1 (installCheckPhase) ⏱ 1m29s
┃ ├─ ⏵ indi-3rdparty-indi-sx-2.2.3.1 (installCheckPhase) ⏱ 1m29s
┃ ├─ ⏵ indi-3rdparty-indi-starbook-ten-2.2.3.1 (installCheckPhase) ⏱ 1m30s
┃ ├─ ⏵ indi-3rdparty-indi-starbook-2.2.3.1 (installCheckPhase) ⏱ 1m31s
┃ ├─ ⏵ indi-3rdparty-indi-shelyak-2.2.3.1 (installCheckPhase) ⏱ 1m35s
┃ ├─ ⏵ indi-3rdparty-indi-rtklib-2.2.3.1 (installCheckPhase) ⏱ 1m37s
┃ ├─ ⏵ indi-3rdparty-indi-rolloffino-2.2.3.1 (installCheckPhase) ⏱ 1m42s
┃ ├─ ⏵ indi-3rdparty-indi-orion-ssg3-2.2.3.1 (installCheckPhase) ⏱ 1m48s
┃ ├─ ⏵ indi-3rdparty-indi-ocs-2.2.3.1 (installCheckPhase) ⏱ 1m51s
┃ ├─ ⏵ indi-3rdparty-indi-nightscape-2.2.3.1 (installCheckPhase) ⏱ 1m51s
┃ ├─ ⏵ indi-3rdparty-indi-nexdome-2.2.3.1 (installCheckPhase) ⏱ 1m54s
┃ ├─ ⏵ indi-3rdparty-indi-mgen-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-maxdomeii-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-limesdr-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-gpsnmea-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-gpsd-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-gpio-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-gphoto-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-eqmod-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-beefocus-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-avalonud-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-armadillo-platypus-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ├─ ⏵ indi-3rdparty-indi-aagcloudwatcher-ng-2.2.3.1 (installCheckPhase) ⏱ 2m9s
┃ ⏵ indi-full-nonfree-2.2.3.1
┣━━━ Builds
┗━ ∑ ⏵ 67 │ ✔ 0 │ ⏸ 0 │ Finished at 02:58:07 after 2m34s
/nix/store/qcfyvkvdlqg44543lp56mqp3j9jq6rhk-indi-full-nonfree-2.2.3.1
```
