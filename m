From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fastmcp
Date: Sat, 03 Jan 2026 23:28:14 +0000
Message-ID: <476673.c3707443537@nixpkgs.nixlore.dev>
In-Reply-To: <476673@nixpkgs.nixlore.dev>
References: <476673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476673#issuecomment-3707443537
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage 

Updating to `2.14.2` fails to build due with

```
       >   - platformdirs not installed
       >   - py-key-value-aio not installed
       >   - pydocket not installed
```

Passing `platformdirs` in `propagatedBuildInputs` fixes that one, but I could not find the 2 others in nipkgs.
