From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Thu, 28 Aug 2025 22:12:12 +0000
Message-ID: <433833.c3235105367@nixpkgs.nixlore.dev>
In-Reply-To: <433833@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#issuecomment-3235105367
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you now need to include tkinter in the python environment.

```
python3Full.withPackages (ps: [ ps.tkinter ])
```

That might make the `full` term misleading, but I want to get rid of X11 support in the cpython derivation.
