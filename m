From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Wed, 04 Mar 2026 22:02:20 +0000
Message-ID: <493446.c4000579075@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-4000579075
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manuel-plavsic I haven't yet had a good look at your latest script, still playing around with manually using calling nmcli radio wwan off/on. Which seems to work.

Actually, maybe I am dense, not sure what benefit you script has over calling a script that just does:

```
nmcli radio wwan off
systemctl suspend
```

Maybe your script works correctly in different situations though. Like disconnecting wwan before shutting down wwan might be a good thing.

Am I bit disappointed, was hoping for a solution where I can close the laptop lid, and everything happens automatically. But I can deal with manually running a script also.

Just to confirm, I probably don't need the ModemManager-stop-before-sleep and ModemManager-restart-after-resume services anymore? Is this correct?
