From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Sun, 26 Apr 2026 22:07:47 +0000
Message-ID: <513610.c4323130373@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4323130373
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if a more universal remarshal-like tool could not be easily made specifically for Nixpkgs usage? I've thought about it before with the idea that [serde](https://serde.rs/) already implements most of the necessary functionality. It would allow using a single tool for all the formats and also allow more streamlined bug fixing for things found in Nixpkgs.

Opened #513796 to implement `formats.toml` in rust, also gave my reasoning to why toml is the only format I implemented
