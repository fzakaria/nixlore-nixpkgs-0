From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add isPE
Date: Fri, 05 Dec 2025 18:55:11 +0000
Message-ID: <468181.r3546022021@nixpkgs.nixlore.dev>
In-Reply-To: <468181@nixpkgs.nixlore.dev>
References: <468181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468181#pullrequestreview-3546022021
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Makes sense. Should probably write down somewhere the matrix of windows targets and their associated `isX` functions. Not necessarily in this PR though. 

|           | MSVC  | MinGW | Cygwin |
|-----------|-------|-------|--------|
| isWindows | true  | true  | false  |
| isUnix    | false | false | true   |
| isMsvc    | true  | false | false  |
| isMinGW   | false | true  | true   |
| isCygwin  | false | false | true   |

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
