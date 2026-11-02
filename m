From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Mon, 02 Nov 2026 09:25:49 +0000
Message-ID: <578819.c6573603463@nixpkgs.nixlore.dev>
In-Reply-To: <578819@nixpkgs.nixlore.dev>
References: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819#issuecomment-6573603463
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was me running:
```
LD_DEBUG=libs wine '/path/to/thprac.exe' 2>&1 | grep -E 'libEGL|libGL|libGLX|calling init' > ./log.txt
```

This is me running:
```
LD_DEBUG=libs wine '/path/to/thprac.exe' > wine-ld-debug.log 2>&1
```

[26.2.3.log](https://github.com/user-attachments/files/34264816/26.2.3.log)

[26.2.4.log](https://github.com/user-attachments/files/34264818/26.2.4.log)

Same results as above.
