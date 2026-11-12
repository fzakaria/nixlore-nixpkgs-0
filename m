From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: add hub.updateOnStart for hermetic deploys
Date: Thu, 12 Nov 2026 23:54:11 +0000
Message-ID: <586947.r5883876008@nixpkgs.nixlore.dev>
In-Reply-To: <586947@nixpkgs.nixlore.dev>
References: <586947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586947#pullrequestreview-5883876008
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just in case if you used AI:
Please don't make the context not more complicated/full than it needs to be. A simple:

```
Added an option to disable `cscli hub update` for `crowdsec-setup`.

I needed it because on some restricted deployments I don't have internet access
or DNS resolution in the beginning which doesn't let the `crowdsec.service` even start.
```

would have been enough if I'm understanding your message correctly.
