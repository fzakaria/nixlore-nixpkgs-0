From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Tue, 20 Oct 2026 17:16:18 +0000
Message-ID: <537108.c6296752609@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-6296752609
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/diwic/dbus-rs/blob/43416cad2dee5067330faf7ffe3b1908e95b0fd4/libdbus-src/build_vendored.rs#L15-L29
`dbus` rust crate vendors `dbus` version 1.14.4. According to https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:freedesktop:dbus:1.14.4:*:*:*:*:*:*:*&resultType=records the only CVE registered is an issue with dbus server, and i'd hope the rust crate only uses the client parts, but this isn't good.
