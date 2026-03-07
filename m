From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: 3.7.0-unstable-2026-01-12 -> 3.7.0-unstable-2026-03-03
Date: Sat, 07 Mar 2026 05:44:47 +0000
Message-ID: <496290.c4015655418@nixpkgs.nixlore.dev>
In-Reply-To: <496290@nixpkgs.nixlore.dev>
References: <496290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496290#issuecomment-4015655418
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nemeott It was broken recently. this version compiles on darwin

```

  pname = "musescore-evolution";
  version = "0-unstable-2026-02-28";

  src = fetchFromGitHub {
    owner = "Jojo-Schmitz";
    repo = "MuseScore";
    rev = "34d8792feceabee9981a7ad60725ad75bc088fe0";
    hash = "sha256-enmuF92y8VE4VFPJAkE58Sew+z28gxTEQnLgk51a/iY=";
  };
```
