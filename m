From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi: trampoline allocation asserts on macOS 27 beta, breaking python "import ctypes"
Date: Mon, 13 Jul 2026 19:31:06 +0000
Message-ID: <541367.c4961812250@nixpkgs.nixlore.dev>
In-Reply-To: <541367@nixpkgs.nixlore.dev>
References: <541367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541367#issuecomment-4961812250
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've observed this. I'm not sure there's too much we can do in the absence of a source release; IIRC the official libffi has its own problems on Darwin, but Randy would probably remember better than myself.

We could potentially stop stripping its headers and stubs from the SDK and let things link directly against the system's version.

(Did you read the automation policy before ticking its checkbox?)
