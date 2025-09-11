From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoclue2: occasional null pointer dereference
Date: Thu, 11 Sep 2025 10:20:09 +0000
Message-ID: <431553.c3279752594@nixpkgs.nixlore.dev>
In-Reply-To: <431553@nixpkgs.nixlore.dev>
References: <431553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431553#issuecomment-3279752594
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for me. This is what I see in the logs when it happens:
```
Sep 11 11:54:13 laptop systemd[1]: Started Location Lookup Service.
Sep 11 11:54:24 laptop .geoclue-wrappe[3001]: Failed to query location: No WiFi networks found
Sep 11 12:01:23 laptop geoclue[3001]: WARNING: Unhandled message: interface=org.freedesktop.DBus, path=/org/freedesktop/DBus, member=ActivatableServicesChanged
Sep 11 12:01:23 laptop geoclue[3001]: WARNING: Unhandled message: interface=org.freedesktop.DBus, path=/org/freedesktop/DBus, member=ActivatableServicesChanged
Sep 11 12:01:23 laptop .geoclue-wrappe[3001]: mm_object_get_path: assertion 'MM_IS_OBJECT (self)' failed
Sep 11 12:01:24 laptop systemd-coredump[32084]: [🡕] Process 3001 (.geoclue-wrappe) of user 990 dumped core.
```
