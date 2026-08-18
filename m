From: "fillon" <fillon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: marktext: incorrect homepage - url redirects to scam websites
Date: Tue, 18 Aug 2026 02:13:34 +0000
Message-ID: <553779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553779
X-GitHub-Login: fillon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The correct homepage from the github repo is:

`https://marktext.me/`

```
meta = {
    description = "Simple and elegant markdown editor, available for Linux, macOS and Windows";
    homepage = "https://www.marktext.cc";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      nh2
      eduarrrd
      bot-wxt1221
    ];
    badPlatforms = [
      "aarch64-darwin"
    ];
    platforms = lib.platforms.unix;
    mainProgram = "marktext";
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553779
