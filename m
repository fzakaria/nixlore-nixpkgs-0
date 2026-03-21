From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 1.4.10 -> 1.6.0, pipewire and wireplumber: move to by-name, modernize
Date: Sat, 21 Mar 2026 16:41:02 +0000
Message-ID: <492490.c4103692373@nixpkgs.nixlore.dev>
In-Reply-To: <492490@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490#issuecomment-4103692373
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having issues with LDAC since this landed in nixos-unstable-small:

```
wireplumber[2941]: spa.bluez5.codecs.ldac: LDAC decoder initialization failed: LDACBT_ERR_FATAL (268981248)
wireplumber[2941]: spa.bluez5.sink.media: 0x55c76e0383a8: codec LDAC initialization failed
```

Earbuds stay silent until I switch to a different codec, like AAC.

My bluetooth earbuds used to work fine with LDAC with just the encoding support, not sure what the decoder is useful for but I get the impression that this is not widely used in any other distro and not tested well at all.
