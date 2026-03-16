From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Mon, 16 Mar 2026 18:52:27 +0000
Message-ID: <495932.c4069874602@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#issuecomment-4069874602
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added some more options disabling bundled libraries. I couldn't disable bundled SOCI by using `-D bundled-soci=OFF`. I'm getting this error during the configure phase. Not sure what's wrong since soci was added to buildInputs.

```
CMake Error at src/database/CMakeLists.txt:80 (target_link_libraries):
  Target "mumble_database" links to:

    SOCI::soci

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.
```
