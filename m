From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newelle: unable to add MCP servers
Date: Fri, 10 Jul 2026 14:26:33 +0000
Message-ID: <540372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540372
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

See https://github.com/qwersyk/Newelle/issues/409

### Steps to reproduce

`nix-shell -p newelle`

### Expected behaviour

- Go to Tools -> MCP Servers
- Add a server

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/0xr16g9shlvfc5h9ln0v3kgsii8z3g5b-newelle-1.4.5/share/newelle/newelle/ui/settings.py", line 1677, in add_thread
    added = mcp_handler.add_mcp_server(
        title=title,
    ...<3 lines>...
        env=env
    )
  File "/nix/store/0xr16g9shlvfc5h9ln0v3kgsii8z3g5b-newelle-1.4.5/share/newelle/newelle/integrations/mcp.py", line 176, in add_mcp_server
    tools = self.sync_get_tools_stdio(command, args or [], env)
  File "/nix/store/0xr16g9shlvfc5h9ln0v3kgsii8z3g5b-newelle-1.4.5/share/newelle/newelle/integrations/mcp.py", line 436, in sync_get_tools_stdio
    from mcp.client.stdio import stdio_client
ModuleNotFoundError: No module named 'mcp'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.13, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers

@That1LinuxGuy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540372
