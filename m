From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma6: Auto rotate screen does not work
Date: Sat, 09 May 2026 21:30:38 +0000
Message-ID: <518448.c4413715221@nixpkgs.nixlore.dev>
In-Reply-To: <518448@nixpkgs.nixlore.dev>
References: <518448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518448#issuecomment-4413715221
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is related with the polkit thing I reported earlier https://github.com/NixOS/nixpkgs/issues/517804 

I noticed these messages in my logs
```
‣ Type=error  Endian=l  Flags=1  Version=1 Cookie=2193  ReplyCookie=656  Timestamp="Sat 2026-05-09 21:26:10.693459 UTC"
  Sender=:1.2  Destination=:1.11
  ErrorName=org.freedesktop.systemd1.NoUnitForPID  ErrorMessage="PID 7263 does not belong to any loaded unit."
  UniqueName=:1.2
  MESSAGE "s" {
          STRING "PID 7263 does not belong to any loaded unit.";
  };
```
```
‣ Type=error  Endian=l  Flags=1  Version=1 Cookie=33  ReplyCookie=78  Timestamp="Sat 2026-05-09 21:26:20.466958 UTC"
  Sender=:1.5  Destination=:1.48
  ErrorName=org.freedesktop.DBus.Error.AccessDenied  ErrorMessage="Not Authorized: Sensor claim not allowed"
  UniqueName=:1.5
  MESSAGE "s" {
          STRING "Not Authorized: Sensor claim not allowed";
  };```
