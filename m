From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Sat, 18 Jul 2026 18:03:53 +0000
Message-ID: <542284.c5012339802@nixpkgs.nixlore.dev>
In-Reply-To: <542284@nixpkgs.nixlore.dev>
References: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-5012339802
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting in a bit of a muddle, but realised I should have mentioned I'm setting  `proprietaryCodecs = true;` in an override. Here's my home-manager module:
```
  programs.vivaldi = {
    enable = true;
    package = (pkgs.vivaldi.override {
      proprietaryCodecs = true;
      enableWidevine = false; # I think this is the default anyway
    });
    [..]
};
```
This seems to have an impact, but I'm confused about what combinations have worked, or failed with which error messages. I will break for supper and start afresh later :)
