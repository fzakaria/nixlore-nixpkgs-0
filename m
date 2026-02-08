From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 15:35:34 +0000
Message-ID: <487045.c3867415422@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#issuecomment-3867415422
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I took a step back and tried again with the vendoring, it works fine for now. Only packages not found in nixpkgs are now vendored.

Next step would be to fix any issues arising when updating python311 to python312 and beyond
