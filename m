From: "dontlookherepls" <dontlookherepls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qt6ct: KDE theming support missing
Date: Sun, 05 Jul 2026 14:30:28 +0000
Message-ID: <489021.c4886387235@nixpkgs.nixlore.dev>
In-Reply-To: <489021@nixpkgs.nixlore.dev>
References: <489021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489021#issuecomment-4886387235
X-GitHub-Login: dontlookherepls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Currently is in .config/share/color-scheme, I don't know any other place.
>
> This path doesn't look correct. I have mine in `~/.local/share/color-schemes/<name>.colors`.

when I build cmake gives me that is missing something:
```
CMake Warning at CMakeLists.txt:40 (find_package):
  By not providing "FindKF6Config.cmake" in CMAKE_MODULE_PATH this project
  has asked CMake to find a package configuration file provided by
  "KF6Config", but CMake did not find one.

  Could not find a package configuration file provided by "KF6Config" with
  any of the following names:

    KF6ConfigConfig.cmake
    kf6config-config.cmake

  Add the installation prefix of "KF6Config" to CMAKE_PREFIX_PATH or set
  "KF6Config_DIR" to a directory containing one of the above files.  If
  "KF6Config" provides a separate development package or SDK, be sure it has
  been installed.


CMake Warning at CMakeLists.txt:41 (find_package):
  By not providing "FindKF6ColorScheme.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "KF6ColorScheme", but CMake did not find one.

  Could not find a package configuration file provided by "KF6ColorScheme"
  with any of the following names:

    KF6ColorSchemeConfig.cmake
    kf6colorscheme-config.cmake

  Add the installation prefix of "KF6ColorScheme" to CMAKE_PREFIX_PATH or set
  "KF6ColorScheme_DIR" to a directory containing one of the above files.  If
  "KF6ColorScheme" provides a separate development package or SDK, be sure it
  has been installed.


CMake Warning at CMakeLists.txt:42 (find_package):
  By not providing "FindKF6IconThemes.cmake" in CMAKE_MODULE_PATH this
  project has asked CMake to find a package configuration file provided by
  "KF6IconThemes", but CMake did not find one.

  Could not find a package configuration file provided by "KF6IconThemes"
  with any of the following names:

    KF6IconThemesConfig.cmake
    kf6iconthemes-config.cmake

  Add the installation prefix of "KF6IconThemes" to CMAKE_PREFIX_PATH or set
  "KF6IconThemes_DIR" to a directory containing one of the above files.  If
  "KF6IconThemes" provides a separate development package or SDK, be sure it
  has been installed.
```
Even without it is able to complete the build process.
