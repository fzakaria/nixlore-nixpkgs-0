From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sane-airscan`: `libsane-airscan.so.1` No such file or directory
Date: Sat, 15 Aug 2026 13:30:16 +0000
Message-ID: <551744.c5302451558@nixpkgs.nixlore.dev>
In-Reply-To: <551744@nixpkgs.nixlore.dev>
References: <551744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551744#issuecomment-5302451558
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you check if those files are there?

```
[07:19:16.835082] [dll] load: searching backend `airscan' in `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane'
[07:19:16.835089] [dll] load: trying to load `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1'
[07:19:16.835099] [dll] load: couldn't open `/nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1' (No such file or directory)
[07:19:16.835133] [dll] load: couldn't find backend `airscan' (No such file or directory)
```

you could also run `file /nix/store/h5dy0x7hqfllphw6pgj2ak58dap54vb6-sane-backends-1.4.0/lib/sane/libsane-airscan.so.1` and `ldd` on it to see if there's something off.
