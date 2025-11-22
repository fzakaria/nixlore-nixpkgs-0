From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Sat, 22 Nov 2025 02:23:08 +0000
Message-ID: <463358.c3565346132@nixpkgs.nixlore.dev>
In-Reply-To: <463358@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#issuecomment-3565346132
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CodedNil I wonder if there might have been a stray slash present, which made `sed` think the regex portion was done? I tried escaping slashes in the models; can you see if that fixes the error?
