From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bun: running a package with `bunx` throws error
Date: Fri, 24 Oct 2025 11:10:22 +0000
Message-ID: <437415.c3442562026@nixpkgs.nixlore.dev>
In-Reply-To: <437415@nixpkgs.nixlore.dev>
References: <437415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437415#issuecomment-3442562026
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce it under generic linux

```
❯ bunx --bun -y @modelcontextprotocol/server-filesystem
Usage: mcp-server-filesystem [allowed-directory] [additional-directories...]
Note: Allowed directories can be provided via:
  1. Command-line arguments (shown above)
  2. MCP roots protocol (if client supports it)
At least one directory must be provided by EITHER method for the server to operate.
Secure MCP Filesystem Server running on stdio
Started without allowed directories - waiting for client to provide roots via MCP protocol
```

Even if the package is reproting a misconfiguration, it seems to run. I tested this inside Fedora 42.
