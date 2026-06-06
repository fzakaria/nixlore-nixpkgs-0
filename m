From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] docker_28: mark as vulnerable
Date: Sat, 06 Jun 2026 10:07:05 +0000
Message-ID: <523061.c4638207484@nixpkgs.nixlore.dev>
In-Reply-To: <523061@nixpkgs.nixlore.dev>
References: <523061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523061#issuecomment-4638207484
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke the default configuration of 25.11, which is configured to use docker_28:

```
       Known issues:
        - docker_28 has been unmaintained since November 2025, use docker_29 or newer instead
```
