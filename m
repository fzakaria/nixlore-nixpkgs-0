From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetragon: 1.6.0 -> 1.7.0
Date: Thu, 06 Aug 2026 19:13:09 +0000
Message-ID: <505418.c5208472182@nixpkgs.nixlore.dev>
In-Reply-To: <505418@nixpkgs.nixlore.dev>
References: <505418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505418#issuecomment-5208472182
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this error message:

`level=error msg="Failed to execute tetragon" error="sensor __base__ from collection __base__ failed to load: failed prog /nix/store/iy89rkdn45rxvl4rnp7l9g91ka2lx4j3-tetragon-1.7.0/lib/tetragon/bpf/bpf_execve_event_v61.o kern_version 459013 loadInstance: opening collection '/nix/store/iy89rkdn45rxvl4rnp7l9g91ka2lx4j3-tetragon-1.7.0/lib/tetragon/bpf/bpf_execve_event_v61.o' failed: program event_execve: load program: permission denied: 603: (85) call bpf_probe_read#4: R2 min value is negative, either use unsigned or 'var &= const' (1012 line(s) omitted)"`
