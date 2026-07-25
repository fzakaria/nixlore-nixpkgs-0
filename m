From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neural-amp-modeler-lv2: refactor
Date: Sat, 25 Jul 2026 19:10:27 +0000
Message-ID: <545062.c5080187142@nixpkgs.nixlore.dev>
In-Reply-To: <545062@nixpkgs.nixlore.dev>
References: <545062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545062#issuecomment-5080187142
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in nixpkgs changes to modules should be prefixed with the module name rather than the type of change, since it's your most recent commit you can do
```
git commit --amend -m "neural-amp-modeler-lv2: set license to gpl3Only"
git push --force-with-lease
```
locally to fix it 👍 

also i built on aarch64-darwin just to make sure that works and it does
