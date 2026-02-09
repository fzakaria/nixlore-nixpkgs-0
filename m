From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neochat: Only opens from a terminal
Date: Mon, 09 Feb 2026 21:42:06 +0000
Message-ID: <452789.c3874018056@nixpkgs.nixlore.dev>
In-Reply-To: <452789@nixpkgs.nixlore.dev>
References: <452789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452789#issuecomment-3874018056
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, Neochat is crashing after it attempts to load into my account, no matter if I launch it from the terminal or the app launcher; this is what Neochat outputted when I attempted to run it:
```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'org.kde.neochat'")
quotient.jobs: Won't proceed with the abandoned request: "GET https://c/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://cr/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://cra/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craf/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: No valid HTTP headers from GET https://craf/.well-known/matrix/client
quotient.jobs: "GetWellknownJob" status NetworkError: Host craf not found
quotient.jobs: "GetWellknownJob": retry #1 in 2 s
quotient.jobs: Won't proceed with the abandoned request: "GET https://craft/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://crafti/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftin/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://crafting/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: No valid HTTP headers from GET https://crafting/.well-known/matrix/client
quotient.jobs: "GetWellknownJob" status NetworkError: Host crafting not found
quotient.jobs: "GetWellknownJob": retry #1 in 2 s
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingc/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingco/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcom/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: No valid HTTP headers from GET https://craftingcom/.well-known/matrix/client
quotient.jobs: "GetWellknownJob" status NetworkError: Host craftingcom not found
quotient.jobs: "GetWellknownJob": retry #1 in 2 s
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcomr/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcomra/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcomrad/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcomrade/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcomrades/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcomrades.n/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcomrades.ne/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.jobs: "GetWellknownJob" stopped without ready network reply
quotient.jobs: Won't proceed with the abandoned request: "GET https://craftingcomrades.net/.well-known/matrix/client"
quotient.jobs: "GetWellknownJob" stopped with empty network reply
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
QHttpNetworkConnectionPrivate::_q_hostLookupFinished could not de-queue request, failed to report HostNotFoundError
quotient.main: .well-known URL for "craftingcomrades.net" is "https://matrix.craftingcomrades.net"
quotient.main: Keychain request: app "neochat" id "@kiyo:craftingcomrades.net-Pickle"
quotient.e2ee: The pickling key loaded from "@kiyo:craftingcomrades.net-Pickle" has length 0 but the library expected 128
quotient.e2ee: Could not setup E2EE for "@kiyo:craftingcomrades.net/J5r15o1Vjx"
quotient.main: CS API versions: r0.0.1 r0.1.0 r0.2.0 r0.3.0 r0.4.0 r0.5.0 r0.6.0 r0.6.1 v1.1 v1.2 v1.3 v1.4 v1.5 v1.8 v1.11 v1.12 v1.13 v1.14
quotient.main: Room versions: "11" is default, full list: QList("6"/"stable", "7"/"stable", "8"/"stable", "9"/"stable", "10"/"stable", "11"/"stable", "12"/"stable", "3"/"unstable", "4"/"unstable", "5"/"unstable")
qrc:/qt/qml/org/kde/neochat/login/WelcomePage.qml:214: TypeError: Property 'closeDialog' of object WelcomePage_QMLTYPE_199(0x55ba0333e5a0) is not a function
qrc:/qt/qml/org/kde/neochat/qml/Main.qml:234:9: QML RoomListPage: Created graphical object was not placed in the graphics scene.
KCrash: Application '.neochat-wrapped' crashing... crashRecursionCounter = 2
zsh: segmentation fault (core dumped)  neochat
```

EDIT: I'm also seeing this with the Flatpak version, which leads me to believe this might be an upstream issue...

EDIT 2: Deleted the Neochat entries in KDE Wallet, and now it works again; I guess something strange happened there which caused Neochat to crash???
