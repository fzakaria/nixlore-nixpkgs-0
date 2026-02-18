From: "MarmaladeSky" <MarmaladeSky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mill: fails with Could not start dynamically linked executable
Date: Wed, 18 Feb 2026 07:14:00 +0000
Message-ID: <489671.c3919119431@nixpkgs.nixlore.dev>
In-Reply-To: <489671@nixpkgs.nixlore.dev>
References: <489671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489671#issuecomment-3919119431
X-GitHub-Login: MarmaladeSky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before there is a fix, it makes sense to highlight the ugly **workaround**:

**build.mill**
```
//| mill-jvm-version: system
```
