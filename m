From: "Pythoner6" <Pythoner6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Tue, 01 Dec 2026 02:07:19 +0000
Message-ID: <547255.c7298259905@nixpkgs.nixlore.dev>
In-Reply-To: <547255@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#issuecomment-7298259905
X-GitHub-Login: Pythoner6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I did something wrong when I copied the definition from this pr into my config, if there's something wrong with the runelite launcher itself, or if I'm doing something else wrong, but when I try to launch the game I'm getting this:

```
2026-12-01 01:58:54 GMT [main] DEBUG net.runelite.launcher.Launcher - Error setting dll blacklist
java.lang.UnsatisfiedLinkError: 'void net.runelite.launcher.Launcher.setBlacklistedDlls(java.lang.String[])'
        at net.runelite.launcher.Launcher.setBlacklistedDlls(Native Method)
        at net.runelite.launcher.Launcher.initDllBlacklist(Launcher.java:997)
        at net.runelite.launcher.Launcher.main(Launcher.java:204)
```
