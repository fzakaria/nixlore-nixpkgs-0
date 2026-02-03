From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freetube: Freetube exports empty subscriptions
Date: Tue, 03 Feb 2026 08:16:39 +0000
Message-ID: <486389.c3839775878@nixpkgs.nixlore.dev>
In-Reply-To: <486389@nixpkgs.nixlore.dev>
References: <486389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486389#issuecomment-3839775878
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could reproduce as well.
Shows an error message pop-up:
```
Unable to write file: NotAllowedError: Failed to execute 'createWritable' on 'FileSystemFileHandle': The request is not allowed by the user agent or the platform in the current context.
```

See: https://github.com/FreeTubeApp/FreeTube/issues/8171#issuecomment-3633146477

We can only try using other electron versions that are in nixpkgs, right?
So this issue can re-occur whenever electron is updated, right?
I could also try to update Freetube to the latest commit and see if that fixes it temporarily.

Any more ideas or opinions on what we should do about this?
