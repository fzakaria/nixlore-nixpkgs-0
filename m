From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: megasync: fails to build
Date: Sat, 13 Dec 2025 08:33:08 +0000
Message-ID: <470381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470381
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`megasync` fails to build with errors specified below

### Steps to reproduce

- Use `nixpkgs` revision `"09eb77e94fa25202af8f3e81ddc7353d9970ac1b"`
- Add `megasync` to `systemPackages`
- Rebuild NixOS

### Expected behaviour

megasync to build and install correctly

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/msg2cxn2za48yx6pfynrwbms4cvdg9f0-020-megasync-sdk-fix-cmake-dependencies-detection.patch?h=megasync-id=ff59780039697591e7e3a966db058b23bee0451c.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/kzlnf35flmz43di3g3z4fnfyqsr8rj2r-020-megasync-sdk-fix-cmake-dependencies-detection.patch?h=megasync-id=ff59780039697591e7e3a966db058b23bee0451c
       Last 25 log lines:
       >         }
       >
       >         #progress {
       >           display: none;
       >           width: 90%;
       >           width: min(20rem, 90%);
       >           height: 2rem;
       >           border-radius: 1rem;
       >           overflow: hidden;
       >           margin: 1rem 0 2rem;
       >                                   outline-offset: 2px;
       >                                    outline: #b16286 solid 4px;
       >                             }
       >
       >         .bar-inner {
       >             background-color: #b16286;
       >             height: 100%;
       >             width: 0;
       >             transition: width 0.25s ease-in;
       >         }
       >            </style><script id="anubis_version" type="application/json">"1.23.1"
       > </script><script id="anubis_challenge" type="application/json">{"rules":{"algorithm":"fast","difficulty":2,"report_as":2},"challenge":{"id":"019b16cc-e195-7780-b38b-63fe6d3a49d3","method":"fast","rand
omData":"985f8892ef15cccc6a8a7a222c4f5e274c44554da0666c85dd71198e9c4ca3ad7b71d1dff7da22577943dffbeb63f66bde8a201d80a85ced5c6479ac283a8828","issuedAt":"2025-12-13T08:21:24.501493998Z","metadata":{"User-Agent":"
curl/8.17.0 Nixpkgs/25.11","X-Real-Ip":"109.164.102.214"},"spent":false}}
       > </script><script id="anubis_base_prefix" type="application/json">""
       > </script><script id="anubis_public_url" type="application/json">""
       > </script></head><body id="top"><main><h1 id="title" class="centered-div">Making sure you&#39;re not a bot!</h1><div class="centered-div"><img id="image" style="width:100%;max-width:256px;" src="/.with
in.website/x/cmd/anubis/static/img/pensive.webp?cacheBuster=1.23.1"> <img style="display:none;" style="width:100%;max-width:256px;" src="/.within.website/x/cmd/anubis/static/img/happy.webp?cacheBuster=1.23.1">
<p id="status">Loading...</p><script async type="module" src="/.within.website/x/cmd/anubis/static/js/main.mjs?cacheBuster=1.23.1"></script><div id="progress" role="progressbar" aria-labelledby="status"><div c
lass="bar-inner"></div></div><details><p>You are seeing this because the administrator of this website has set up Anubis to protect the server against the scourge of AI companies aggressively scraping websites
. This can and does cause downtime for the websites, which makes their resources inaccessible for everyone.</p><p>Anubis is a compromise. Anubis uses a Proof-of-Work scheme in the vein of Hashcash, a proposed 
proof-of-work scheme for reducing email spam. The idea is that at individual scales the additional load is ignorable, but at mass scraper levels it adds up and makes scraping much more expensive.</p><p>Ultimat
ely, this is a placeholder solution so that more time can be spent on fingerprinting and identifying headless browsers (EG: via how they do font rendering) so that the challenge proof of work page doesn&#39;t 
need to be presented to users that are much more likely to be legitimate.</p><p>Please note that Anubis requires the use of modern JavaScript features that plugins like JShelter will disable. Please disable JS
helter or other such plugins for this domain.</p></details><noscript><p>Sadly, you must enable JavaScript to get past this challenge. This is required because AI companies have changed the social contract arou
nd how website hosting works. A no-JS solution is a work-in-progress.</p></noscript><div id="testarea"></div></div><footer><div class="centered-div"><p>Protected by <a href="https://github.com/TecharoHQ/anubis
">Anubis</a> From <a href="https://techaro.lol">Techaro</a>. Made with ❤️ in 🇨🇦.</p><p>Mascot design by <a href="https://bsky.app/profile/celphase.bsky.social">CELPHASE</a>.</p><p>This website is running Anubi
s version <code>1.23.1</code>.</p></div></footer></main></body></html>
       For full logs, run:
         nix log /nix/store/msg2cxn2za48yx6pfynrwbms4cvdg9f0-020-megasync-sdk-fix-cmake-dependencies-detection.patch?h=megasync-id=ff59780039697591e7e3a966db058b23bee0451c.drv
error: Cannot build '/nix/store/jfgcasmz6b7kmm0gcnxzqddi9s6yknmv-megasync-5.16.0.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xa0ikbv8py002fg42fnjy4pcr5v1nmfc-megasync-5.16.0.2
error: Cannot build '/nix/store/2gcn85mf50ricwfqjr7sv15lq01gshpr-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qswk14czx33zq9v5kv0a54sswydjs6mz-system-path
error: Cannot build '/nix/store/f875p9cbdzxwrhl95yb3b43fvav4y26g-nixos-system-Simon-s-Workstation-25.11.20251209.09eb77e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5gypv4pdczbs3vw2n9k1kwib7vcnfb8w-nixos-system-Simon-s-Workstation-25.11.20251209.09eb77e
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."Workstation".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251104.ca534a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/5xlv8zvz1m19x9hx1ilyw0as7z7l8q4x-source`
```
### Notify maintainers

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470381
