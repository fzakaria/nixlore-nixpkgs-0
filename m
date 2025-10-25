From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.8.1 -> 1.9.1
Date: Sat, 25 Oct 2025 18:06:33 +0000
Message-ID: <451818.c3446988982@nixpkgs.nixlore.dev>
In-Reply-To: <451818@nixpkgs.nixlore.dev>
References: <451818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451818#issuecomment-3446988982
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `patchFlags = [ "-Np1" ]` to mimic what's happening in https://github.com/vinegarhq/wine-builds/blob/6da7a84b1a8c089178ad875db7170debb57cad00/.github/workflows/wine.yml. But it still doesn't work. @ryand56, how does it work for them and their github workflows pipeline? Maybe settling a modified version of their patch in nixpkgs just to fix some unexplainable error is not the best solution...
