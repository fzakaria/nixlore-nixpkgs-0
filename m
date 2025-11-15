From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.0.0 -> 1.1.0
Date: Sat, 15 Nov 2025 22:34:07 +0000
Message-ID: <461805.c3536995451@nixpkgs.nixlore.dev>
In-Reply-To: <461805@nixpkgs.nixlore.dev>
References: <461805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461805#issuecomment-3536995451
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bandithedoge Github is having issues:
```
fatal: unable to access 'https://github.com/ZL-Audio/ZLEqualizer.git/': Could not resolve host: github.com (Could not contact DNS servers)
```
https://github.com/bandithedoge/nixpkgs-review-gha/actions/runs/19396207122/job/55496582284#step:6:300


EDIT:

Also in the linux build, something is fishy:
```
error: hash mismatch in fixed-output derivation '/nix/store/7mwqb1ra7rm6s1h4q2m6frh1vicv8lzz-source.drv':
         specified: sha256-7U6qukR+S0DFdU89Pu5+0AQAiKGtqPT0qc1gORRxxhQ=
            got:    sha256-WJcQ81BC4P6ED1Q5oO7iJ9CHU/P899Eb7grt0asy5is=
```
https://github.com/bandithedoge/nixpkgs-review-gha/actions/runs/19396207122/job/55496582286#step:6:424

On my local machine, I changed the hash again to check it, and I got the same one that was specified in the PR...
¯\\\_(ツ)_/¯
