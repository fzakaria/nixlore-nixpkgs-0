From: "Claudiney-Santos" <Claudiney-Santos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: megasync
Date: Wed, 10 Dec 2025 23:01:35 +0000
Message-ID: <469737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469737
X-GitHub-Login: Claudiney-Santos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Allow unfree packages:
```sh
export NIXPKGS_ALLOW_UNFREE=1
```
Try to set up an environment with megasync:
```sh
nix-shell -p megasync
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building '/nix/store/n4ckbvx2hr9pryrqw75lyqq49n1xk9hc-source.drv'...
copying path '/nix/store/8gj21dxhygyj86kws2xzy4316s4r3dw4-qtsvg-5.15.18-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/41vs5xiqr9cy8hg8rmzs0vyjma3g58z4-qtx11extras-5.15.18-dev' from 'https://cache.nixos.org'...
exporting https://github.com/meganz/MEGAsync.git (rev refs/tags/v5.16.0.2_Linux) into /nix/store/syvy3n93axsyxjkrjhrwvbgjvn3h2vq9-source
Initialized empty Git repository in /nix/store/syvy3n93axsyxjkrjhrwvbgjvn3h2vq9-source/.git/
copying path '/nix/store/80082s9kxmhzl1s0i798ln0nqk0xckzg-qtdeclarative-5.15.18-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/idv1q7mdsd3lfy3i5xbr5x4rnzzvla0d-qtgraphicaleffects-5.15.18-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9r49gf4d0x16pis70aphrr5v1hm95q2d-qtquickcontrols-5.15.18-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4rcw1ydqc8n41xab2akfm9fw2xfgp377-qtquickcontrols2-5.15.18-dev' from 'https://cache.nixos.org'...
remote: Enumerating objects: 3446, done.
copying path '/nix/store/zz2p0nia5ivpygzj0grh3i127awpims6-qtwayland-5.15.18-dev' from 'https://cache.nixos.org'...
remote: Counting objects: 100% (3446/3446), done.
100  4195   0  4195   0     0  4524     0  --:--:-- --:--:-- --:--:--  4520
error: Normalized patch '/build/patch' is empty (while the fetched file was not)!
Did you maybe fetch a HTML representation of a patch instead of a raw patch?
Fetched file was:
<!doctype html><html lang="en"><head><title>Making sure you&#39;re not a bot!</title><link rel="stylesheet" href="/.within.website/x/xess/xess.min.css?cachebuster=1.23.1"><meta name="viewport" content="width=device-width, initial-scale=1.0"><meta name="robots" content="noindex,nofollow"><style>
        body,
        html {
            height: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin-left: auto;
            margin-right: auto;
        }

        .centered-div {
            text-align: center;
        }

        #status {
            font-variant-numeric: tabular-nums;
        }

        #progress {
          display: none;
          width: 90%;
          width: min(20rem, 90%);
          height: 2rem;
          border-radius: 1rem;
          overflow: hidden;
          margin: 1rem 0 2rem;
                                        outline-offset: 2px;
                                        outline: #b16286 solid 4px;
                                }

        .bar-inner {
            background-color: #b16286;
            height: 100%;
            width: 0;
            transition: width 0.25s ease-in;
        }
        </style><script id="anubis_version" type="application/json">"1.23.1"
</script><script id="anubis_challenge" type="application/json">{"rules":{"algorithm":"fast","difficulty":2,"report_as":2},"challenge":{"id":"019b0a90-558e-7c2d-98b5-226b87ced239","method":"fast","randomData":"fa0bef399466f4da7259e215b329f9f523902288fc95e7a035870bea4677b460d25521e3bf97f52f2f41c262ba8c0e0372521f05912179000059374c817b583d","issuedAt":"2025-12-10T23:19:49.902799962Z","metadata":{"User-Agent":"curl/8.17.0 Nixpkgs/25.11","X-Real-Ip":"2804:7acc:a28:4400:8afa:e9dd:778b:6ee1"},"spent":false}}
</script><script id="anubis_base_prefix" type="application/json">""
</script><script id="anubis_public_url" type="application/json">""
</script></head><body id="top"><main><h1 id="title" class="centered-div">Making sure you&#39;re not a bot!</h1><div class="centered-div"><img id="image" style="width:100%;max-width:256px;" src="/.within.website/x/cmd/anubis/static/img/pensive.webp?cacheBuster=1.23.1"> <img style="display:none;" style="width:100%;max-width:256px;" src="/.within.website/x/cmd/anubis/static/img/happy.webp?cacheBuster=1.23.1"><p id="status">Loading...</p><script async type="module" src="/.within.website/x/cmd/anubis/static/js/main.mjs?cacheBuster=1.23.1"></script><div id="progress" role="progressbar" aria-labelledby="status"><div class="bar-inner"></div></div><details><p>You are seeing this because the administrator of this website has set up Anubis to protect the server against the scourge of AI companies aggressively scraping websites. This can and does cause downtime for the websites, which makes their resources inaccessible for everyone.</p><p>Anubis is a compromise. Anubis uses a Proof-of-Work scheme in the vein of Hashcash, a proposed proof-of-work scheme for reducing email spam. The idea is that at individual scales the additional load is ignorable, but at mass scraper levels it adds up and makes scraping much more expensive.</p><p>Ultimately, this is a placeholder solution so that more time can be spent on fingerprinting and identifying headless browsers (EG: via how they do font rendering) so that the challenge proof of work page doesn&#39;t need to be presented to users that are much more likely to be legitimate.</p><p>Please note that Anubis requires the use of modern JavaScript features that plugins like JShelter will disable. Please disable JShelter or other such plugins for this domain.</p></details><noscript><p>Sadly, you must enable JavaScript to get past this challenge. This is required because AI companies have changed the social contract around how website hosting works. A no-JS solution is a work-in-progress.</p></noscript><div id="testarea"></div></div><footer><div class="centered-div"><p>Protected by <a href="https://github.com/TecharoHQ/anubis">Anubis</a> From <a href="https://techaro.lol">Techaro</a>. Made with ❤ in 🇨🇦/p><p>Mascot design by <a href="https://bsky.app/profile/celphase.bsky.social">CELPHASE</a>.</p><p>This website is running Anubis version <code>1.23.1</code>.</p></div></footer></main></body></html>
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
       > </script><script id="anubis_challenge" type="application/json">{"rules":{"algorithm":"fast","difficulty":2,"report_as":2},"challenge":{"id":"019b0a90-558e-7c2d-98b5-226b87ced239","method":"fast","randomData":"fa0bef399466f4da7259e215b329f9f523902288fc95e7a035870bea4677b460d25521e3bf97f52f2f41c262ba8c0e0372521f05912179000059374c817b583d","issuedAt":"2025-12-10T23:19:49.902799962Z","metadata":{"User-Agent":"curl/8.17.0 Nixpkgs/25.11","X-Real-Ip":"2804:7acc:a28:4400:8afa:e9dd:778b:6ee1"},"spent":false}}
       > </script><script id="anubis_base_prefix" type="application/json">""
       > </script><script id="anubis_public_url" type="application/json">""
       > </script></head><body id="top"><main><h1 id="title" class="centered-div">Making sure you&#39;re not a bot!</h1><div class="centered-div"><img id="image" style="width:100%;max-width:256px;" src="/.within.website/x/cmd/anubis/static/img/pensive.webp?cacheBuster=1.23.1"> <img style="display:none;" style="width:100%;max-width:256px;" src="/.within.website/x/cmd/anubis/static/img/happy.webp?cacheBuster=1.23.1"><p id="status">Loading...</p><script async type="module" src="/.within.website/x/cmd/anubis/static/js/main.mjs?cacheBuster=1.23.1"></script><div id="progress" role="progressbar" aria-labelledby="status"><div class="bar-inner"></div></div><details><p>You are seeing this because the administrator of this website has set up Anubis to protect the server against the scourge of AI companies aggressively scraping websites. This can and does cause downtime for the websites, which makes their resources inaccessible for everyone.</p><p>Anubis is a compromise. Anubis uses a Proof-of-Work scheme in the vein of Hashcash, a proposed proof-of-work scheme for reducing email spam. The idea is that at individual scales the additional load is ignorable, but at mass scraper levels it adds up and makes scraping much more expensive.</p><p>Ultimately, this is a placeholder solution so that more time can be spent on fingerprinting and identifying headless browsers (EG: via how they do font rendering) so that the challenge proof of work page doesn&#39;t need to be presented to users that are much more likely to be legitimate.</p><p>Please note that Anubis requires the use of modern JavaScript features that plugins like JShelter will disable. Please disable JShelter or other such plugins for this domain.</p></details><noscript><p>Sadly, you must enable JavaScript to get past this challenge. This is required because AI companies have changed the social contract around how website hosting works. A no-JS solution is a work-in-progress.</p></noscript><div id="testarea"></div></div><footer><div class="centered-div"><p>Protected by <a href="https://github.com/TecharoHQ/anubis">Anubis</a> From <a href="https://techaro.lol">Techaro</a>. Made with ❤ in 🇨🇦/p><p>Mascot design by <a href="https://bsky.app/profile/celphase.bsky.social">CELPHASE</a>.</p><p>This website is running Anubis version <code>1.23.1</code>.</p></div></footer></main></body></html>
       For full logs, run:
         nix log /nix/store/msg2cxn2za48yx6pfynrwbms4cvdg9f0-020-megasync-sdk-fix-cmake-dependencies-detection.patch?h=megasync-id=ff59780039697591e7e3a966db058b23bee0451c.drv
error: Cannot build '/nix/store/jfgcasmz6b7kmm0gcnxzqddi9s6yknmv-megasync-5.16.0.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xa0ikbv8py002fg42fnjy4pcr5v1nmfc-megasync-5.16.0.2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.1335.09eb77e94fa2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/j4hbw1ws742nmsfhbd9r22k1qgivk7hc-nixos-25.11/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469737
