From: "umar456" <umar456@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arrayfire: add OpenCL libs
Date: Tue, 28 Feb 2023 18:34:55 +0000
Message-ID: <71487.c1448672639@nixpkgs.nixlore.dev>
In-Reply-To: <71487@nixpkgs.nixlore.dev>
References: <71487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71487#issuecomment-1448672639
X-GitHub-Login: umar456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our CMake tries to find OpenCL libraries on the system and if its not installed it will disable the building on that backend. I am not sure about the configuration of the build system so I don't know what could be the issue there. Its possible that the libOpenCL.so and the headers are not found by the FindOpenCL.cmake config. You can manually set the undefined OpenCL variables in the build script if you know where they are.
