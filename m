From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.7.5 -> 3.0.0
Date: Fri, 03 Jul 2026 08:15:55 +0000
Message-ID: <537930.c4874215586@nixpkgs.nixlore.dev>
In-Reply-To: <537930@nixpkgs.nixlore.dev>
References: <537930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537930#issuecomment-4874215586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immich seems to now require ffprobe to do metadata extraction but jellyfin-ffmpeg seems to not contain it:

```
Jul 03 10:11:54 hydrogen immich[927933]: [Nest] 927933  - 07/03/2026, 10:11:54 AM   ERROR [Microservices:{"id":"392efc5d-961a-424c-8184-40ed31d1d3d4"}] Unable to run job handler (AssetExtractMetadata): Error: Cannot find ffprobe
```

```
 ➜ nix build jellyfin-ffmpeg
 ➜ tree result-bin/bin/
 bin
└──  qt-faststart
```

also see https://github.com/search?q=repo%3Aimmich-app%2Fimmich%20ffprobe&type=code
