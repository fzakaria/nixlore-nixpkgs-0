From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Fri, 22 Aug 2025 17:07:04 +0000
Message-ID: <433244.c3215038628@nixpkgs.nixlore.dev>
In-Reply-To: <433244@nixpkgs.nixlore.dev>
References: <433244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433244#issuecomment-3215038628
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe those sandbox profiles need to be updated to support other OS versions. The only builder I've tested on is running 15.6.1. You don't happen to know what yours is using?

They seem to be on macOS 15.5:
```
Runner Image Provisioner
  Hosted Compute Agent
  Version: 20250818.377
  Commit: 3c593e9f75fe0b87e893bca80d6e12ba089c61fc
  Build Date: 2025-08-18T14:52:18Z
Operating System
  macOS
  15.5
  24F74
Runner Image
  Image: macos-15-arm64
  Version: 20250818.2206
  Included Software: https://github.com/actions/runner-images/blob/macos-15-arm64/20250818.2206/images/macos/macos-15-arm64-Readme.md
  Image Release: https://github.com/actions/runner-images/releases/tag/macos-15-arm64%2F20250818.2206
```
