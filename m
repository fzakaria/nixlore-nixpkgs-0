From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Sat, 09 May 2026 23:25:37 +0000
Message-ID: <504660.c4413942212@nixpkgs.nixlore.dev>
In-Reply-To: <504660@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#issuecomment-4413942212
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found the fix:
```
  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
```

you may also remove pytest-sugar, it is only for pretty printing
