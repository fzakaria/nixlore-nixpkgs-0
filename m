From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Packages: many Python3Packages are not able to build src attribute
Date: Mon, 15 Dec 2025 19:45:54 +0000
Message-ID: <471115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471115
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

0b7f9782007bce4a7a7adc4c22999582dddc60d1

### Package list

- binance-connector - I couldn't find the release for this 
- oslo-metrics - I'm not sure why the source 404s for this
- youtube-dl - ~~this has been dead since 2021 (replaced with yt-dlp), I think it should be removed. However, there are enough other packages depending on it that it is difficult to remove.~~ edit: as @jopejoe1 said, youtube-dl is maintained. The yt-dlp tld src is dead but the source seems to be live [here](https://github.com/ytdl-org/youtube-dl) so I think we should either update the version and/or move the src to github.
- youtube-dl-light 
- oscal-compass - this release's submodules have been moved/privated. Might be less work to just upgrade

There are many others that I tried to fix [here](https://github.com/NixOS/nixpkgs/pull/470777) and will enumerate shortly in another edit: 

python3Packages.paddle2onnx
python3Packages.z3c-checkversions
python3Packages.tracing
python3Packages.threadpool
python3Packages.sacremoses
python3Packages.qnap-qsw
python3Packages.pytm
python3Packages.pylxd
python3Packages.pyls-flake8
python3Packages.pylion
python3Packages.pycrc
python3Packges.pyairports
python3Packages.pushbullet-py
python3Packages.pomegranate
python3Packages.polling
python3Packages.paypal-checkout-serversdk
python3Packages.pandoc-xnos
python3Packages.pandas-ta
python3Packages.ossapi
python3Packages.onnxslim
python3Packages.nad-reciever
python3Packages.keyutils
python3Packages.insteon-frontend-home-assistant
python3Packages.hoomd-blue
python3Packages.grammalecte
python3Packages.exdown
python3Packages.e3-testsuite
python3Packages.colanderalchemy
python3Packages.bluecurrent-api



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471115
