From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: init at 2026-06-18T00-00-00Z
Date: Wed, 10 Jun 2026 13:24:09 +0000
Message-ID: <525650.c4670679066@nixpkgs.nixlore.dev>
In-Reply-To: <525650@nixpkgs.nixlore.dev>
References: <525650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525650#issuecomment-4670679066
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestions completed. I did not add the following suggestions as I feel that it is more of a nitpick.
```nix
   - mv "$out/bin/minio" "$out/bin/silo"
   + ln -s "$out/bin/minio" "$out/bin/silo"
```
Since we are renaming the $out path here, I don't see the need for a symlink.
