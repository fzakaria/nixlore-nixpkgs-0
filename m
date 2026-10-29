From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.kitinerary
Date: Thu, 29 Oct 2026 11:37:33 +0000
Message-ID: <580478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580478
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Simply adding the package to `environment.systemPackages` and updating the nixpkgs channel / flake resulted in the build error for me.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/351139600/step/1/log

### Relevant log output
```console
FAILED: [code=1] src/lib/CMakeFiles/KPim6Itinerary.dir/pdf/pdfdocument.cpp.o 
/nix/store/0592hadxldzhhd3ppc6nskslzd39fwlz-gcc-wrapper-15.3.0/bin/g++ -DBOOST_ATOMIC_DYN_LINK -DBOOST_ATOMIC_NO_LIB -DBOOST_CHRONO_DYN_LINK -DBOOST_CHRONO_NO_LIB -DBOOST_CONTAINER_DYN_LINK -DBOOST_CONTAINER_NO_LIB -DBOOST_DATE_TIME_DYN_LINK -DBOOST_DATE_TIME_NO_LIB -DBOOST_THREAD_DYN_LINK -DBOOST_THREAD_NO_LIB -DKF_DEPRECATED_WARNINGS_SINCE=0x70000 -DKF_DISABLE_DEPRECATED_BEFORE_AND_AT=0x60a00 -DKPim6Itinerary_EXPORTS -DQT_CORE_LIB -DQT_DEPRECATED_WARNINGS_SINCE=0x70000 -DQT_DISABLE_DEPRECATED_BEFORE=0x60900 -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_CAST_FROM_ASCII -DQT_NO_CAST_FROM_BYTEARRAY -DQT_NO_CAST_TO_ASCII -DQT_NO_CONTEXTLESS_CONNECT -DQT_NO_DEBUG -DQT_NO_FOREACH -DQT_NO_KEYWORDS -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_NO_URL_CAST_FROM_STRING -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_STRICT_ITERATORS -DQT_USE_QSTRINGBUILDER -DTRANSLATION_DOMAIN=\"kitinerary6\" -D_GNU_SOURCE -D_LARGEFILE64_SOURCE -I/build/kitinerary-26.04.3/build/src/lib -I/build/kitinerary-26.04.3/src/lib -I/build/kitinerary-26.04.3/build -I/nix/store/4whpp6614ai01f0pxk39a0zbabj0rw8v-libxml2-2.15.4-dev/include/libxml2 -isystem /build/kitinerary-26.04.3/build/src/lib/KPim6Itinerary_autogen/include -isystem /nix/store/13zcfv30bdh4z5zm11wyb0jn0apb76cf-qtbase-6.11.2/include/QtCore -isystem /nix/store/13zcfv30bdh4z5zm11wyb0jn0apb76cf-qtbase-6.11.2/mkspecs/linux-g++ -isystem /nix/store/23v2lf947vivy11s85q428zyfp5mchg0-kmime-26.04.3-dev/include/KPim6/KMime -isystem /nix/store/5q9ba07g59686f33r0c2k6z2nsy8pfly-qtdeclarative-6.11.2/include/QtQml -isystem /nix/store/5q9ba07g59686f33r0c2k6z2nsy8pfly-qtdeclarative-6.11.2/include/QtQmlIntegration -isystem /nix/store/13zcfv30bdh4z5zm11wyb0jn0apb76cf-qtbase-6.11.2/include/QtNetwork -isystem /nix/store/qril67b67dpjmcmy11b8dmxxmaljms84-karchive-6.26.0-dev/include/KF6/KArchive -isystem /nix/store/vlv3ch4rlbpljmkws6479rfha3lvrd86-ki18n-6.26.0-dev/include/KF6/KI18n -isystem /nix/store/vlv3ch4rlbpljmkws6479rfha3lvrd86-ki18n-6.26.0-dev/include/KF6/KI18nLocaleData -isystem /nix/store/arj0bx4a1v6zifmmclwihi8gi6lrnrgx-kcalendarcore-6.26.0-dev/include/KF6/KCalendarCore -isystem /nix/store/13zcfv30bdh4z5zm11wyb0jn0apb76cf-qtbase-6.11.2/include/QtGui -isystem /nix/store/ylmi2znfd14adiwxvd5fz4z27z4d9lb0-kcodecs-6.26.0-dev/include/KF6/KCodecs -isystem /nix/store/8xx13pxarwlf997dhxspwv9d89r8lm2d-kcontacts-6.26.0-dev/include/KF6/KContacts -isystem /nix/store/6czlfcrn8spf1jlxpa9jv5yjh34hpdv9-kpkpass-26.04.3-dev/include/KPim6 -isystem /nix/store/2mbvvi1gnbsq4rabpz7kzd3430jcz0kx-poppler-qt6-26.10.0-dev/include/poppler -fno-operator-names -fno-exceptions -Wall -Wextra -Wcast-align -Wchar-subscripts -Wformat-security -Wno-long-long -Wpointer-arith -Wundef -Wnon-virtual-dtor -Woverloaded-virtual -Werror=return-type -Werror=init-self -Werror=undef -Wvla -Wdate-time -Wsuggest-override -Wlogical-op -pedantic -Wzero-as-null-pointer-constant -Wmissing-include-dirs -fdiagnostics-color=always -O3 -DNDEBUG -std=c++20 -fPIC -fvisibility=hidden -fvisibility-inlines-hidden -fPIC -MD -MT src/lib/CMakeFiles/KPim6Itinerary.dir/pdf/pdfdocument.cpp.o -MF src/lib/CMakeFiles/KPim6Itinerary.dir/pdf/pdfdocument.cpp.o.d -o src/lib/CMakeFiles/KPim6Itinerary.dir/pdf/pdfdocument.cpp.o -c /build/kitinerary-26.04.3/src/lib/pdf/pdfdocument.cpp
/build/kitinerary-26.04.3/src/lib/pdf/pdfdocument.cpp: In member function ‘QDateTime KItinerary::PdfDocument::creationTime() const’:
/build/kitinerary-26.04.3/src/lib/pdf/pdfdocument.cpp:344:73: error: no matching function for call to ‘std::unique_ptr<GooString>::unique_ptr(std::optional<std::__cxx11::basic_string<char> >)’
  344 |     std::unique_ptr<GooString> dt(d->m_popplerDoc->getDocInfoCreatDate());
      |                                                                         ^
/build/kitinerary-26.04.3/src/lib/pdf/pdfdocument.cpp:344:73: note: there are 9 candidates
...
```
### Additional context

Based on [the same function in the master branch](https://github.com/KDE/kitinerary/blob/master/src/lib/pdf/pdfdocument.cpp#L339-L348), it looks like this was caused by a change in Poppler, as the updated function has a check for Poppler 26.7.90 or newer. It looks like Poppler was updated from 26.6.0 to 26.10.0 in #569531, which should explain the breakage. EDIT: [Here's the commit that added the version check](https://github.com/KDE/kitinerary/commit/4b045ba2c8b2bda899a7ef77a3a68666d62a8423).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261025.1f607aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/g36zcl1fwsrbg2yfh4ml4f3b9lkq3v1v-source`

### Notify maintainers

@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580478
