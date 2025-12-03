From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Wed, 03 Dec 2025 16:23:05 +0000
Message-ID: <446714.c3607695029@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#issuecomment-3607695029
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything, what I need, works on my x86_64 System.

I mean, I get the following error message:

```
╭─ Failed to start built-in MCP server ───────────────────────────────────────╮
│                                                                             │
│ Failed to start STDIO MCP server: atlassian (command:                       │
│ /home/ma/.local/share/acli/1.3.7-stable/plugin/rovodev/at...              │
│                                                                             │
│ If you continue to see this error, please report it to the Rovo Dev team:   │
│ https://customerfeedback.atlassian.net/servicedesk/customer/portal/159/grou │
│ p/220/create/3002                                                           │
│                                                                             │
│ Tools from this server will not be available.                               │
│                                                                             │
╰─────────────────────────────────────────────────────────────────────────────╯
⚠ Started 1 of 2 MCP servers
```
But I got it already before, but I just use `acli rovodev run` as an ai for programming. I don't know exactly, what Jira is, another ai told me, that the error message means, that I cannot use Jira. For me no problem. But if you want to fix it for other people: If I try to start the file myself outside of acli, I get the error:
```
$ ./.local/share/acli/1.3.7-stable/plugin/rovodev/atlassian_cli_rovodev 
Could not start dynamically linked executable: ./.local/share/acli/1.3.7-stable/plugin/rovodev/atlassian_cli_rovodev
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
But thank you for your work :-)
