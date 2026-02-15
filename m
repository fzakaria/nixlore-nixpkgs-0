From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-media-controls: 0.4.1 -> 0.5.0
Date: Sun, 15 Feb 2026 13:08:33 +0000
Message-ID: <445693.c3904421678@nixpkgs.nixlore.dev>
In-Reply-To: <445693@nixpkgs.nixlore.dev>
References: <445693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445693#issuecomment-3904421678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package fails to build since this was merged:
```
-- Configuring done (2.5s)
CMake Error at CMakeLists.txt:37 (target_link_libraries):
  Target "media-controls" links to:

    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


CMake Generate step failed.  Build files cannot be regenerated correctly.
```
