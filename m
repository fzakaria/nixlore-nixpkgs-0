From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sun, 29 Mar 2026 09:13:10 +0000
Message-ID: <431820.c4149759129@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-4149759129
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However the programs inside of the `Program Files` folders, what is the traditional directory structure. Like if I install a package, what does the tree show in the folder.

`C:\Program Files\NAME1\NAME2.exe`
NAME1 Is typically either the org name or program name, usually program name.
NAME2 Is typically the program name.

It is important to note that the convention for 32 bit going in the x86 variant and 64 bit in the normal one is a very loose convention and very often NOT followed.

As for everything besides the exe? Not very consistent tbh. In windows land this is extremely dependent on the developer, org, language, deployment model, etc.

Usually how it goes is aside from system resources, absolutely everything for a program gets slapped in its installation folder... *everything*...
This means libs, assets, all the things. Thankfully they at least keep state out of it...

For example, if the project is a C# project, odds are the folder is just a handful of libraries and a thin loader executable that bootstraps the libs the logic is in.
