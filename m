From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Fri, 28 Nov 2025 02:15:00 +0000
Message-ID: <465340.c3587704393@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3587704393
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ha, good catch. Same thing appears in the ~/Library log files here.

```console
2025-11-28 11:10:01.819 [info] SystemComponent::SystemComponent(QObject *)::(anonymous class)::operator() @ 68 - Retrying connectivity check for "https://myhostname"
2025-11-28 11:10:01.827 [warning] SystemComponent::resolveUrl(const QString &, std::function)::(anonymous class)::operator() @ 320 - resolveUrl: error: "SSL handshake failed: The issuer certificate of a locally looked up certificate could not be found"
2025-11-28 11:10:01.830 [warning] (QString)::(anonymous class)::operator()(const QString &)::(anonymous class)::operator( @ 388 - checkServerConnectivity: error: "SSL handshake failed: The issuer certificate of a locally looked up certificate could not be found"
```

In my case it's a self-signed cert added to the macos keychain manually and working with the previous version of JMP.
