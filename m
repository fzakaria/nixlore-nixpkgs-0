From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ciscoPacketTracer8
Date: Thu, 19 Feb 2026 20:36:03 +0000
Message-ID: <483113.c3929829739@nixpkgs.nixlore.dev>
In-Reply-To: <483113@nixpkgs.nixlore.dev>
References: <483113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483113#issuecomment-3929829739
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cisco Packet Tracer is proprietary software which can't be downloaded automatically, you can download it from www.netacad.com by creating an account and signing up for a free course.

The Cisco Packet Tracer package needs to be updated as starting with version 9.0.0, the program is distributed as a deb file containing an appimage, you can extract this appimage and run it using appimage-run.
