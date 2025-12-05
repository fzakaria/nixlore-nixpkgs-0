From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema-cli: 0.37.2 -> 0.37.4
Date: Fri, 05 Dec 2025 01:13:35 +0000
Message-ID: <467911.c3614923300@nixpkgs.nixlore.dev>
In-Reply-To: <467911@nixpkgs.nixlore.dev>
References: <467911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467911#issuecomment-3614923300
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick checked with https://github.com/kachick/dprint-plugin-typstyle/blob/9d10b809885e3a5b6b2d490e39883e686ba2e40e/scripts/test-jsonschema.bash#L7
```console
> /nix/store/4ldwylgpaz5nk040231rprakmlrh30nr-jsonschema-cli-0.37.4/bin/jsonschema-cli ./result/share/schema.json --instance <(yq --output-format json '.typst' ./tests/all/dprint.json)
/proc/self/fd/11 - VALID
```
@NixOS/nixpkgs-merge-bot merge
