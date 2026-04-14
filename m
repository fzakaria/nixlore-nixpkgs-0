From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: Fix usage
Date: Tue, 14 Apr 2026 17:59:30 +0000
Message-ID: <509509.c4246060437@nixpkgs.nixlore.dev>
In-Reply-To: <509509@nixpkgs.nixlore.dev>
References: <509509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509509#issuecomment-4246060437
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#509509](https://github.com/NixOS/nixpkgs/pull/509509)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509509`
Commit: [`0e3c7eb602a3ba8f16031dcf2b887edab033c352`](https://github.com/NixOS/nixpkgs/commit/0e3c7eb602a3ba8f16031dcf2b887edab033c352) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e3c7eb602a3ba8f16031dcf2b887edab033c352..pull/509509/head))
Merge: [`c602976c65049989c372a3594943913d54bee076`](https://github.com/NixOS/nixpkgs/commit/c602976c65049989c372a3594943913d54bee076)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/24414262137

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mavproxy
- mavproxy.dist

---

Error logs: `x86_64-linux`

mavproxy
<pre>patching script interpreter paths in /nix/store/d6pp56bsw0cy7rnwhhr1rnv9cy7l24vw-MAVProxy-1.8.74-dist
Rewriting #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 to #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12
wrapping `/nix/store/3py6mkd2sw5kgfcj61pqm8i17gqp4fgf-MAVProxy-1.8.74/bin/MAVExplorer.py&#x27;...
Rewriting #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 to #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12
wrapping `/nix/store/3py6mkd2sw5kgfcj61pqm8i17gqp4fgf-MAVProxy-1.8.74/bin/mavflightview.py&#x27;...
Rewriting #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 to #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12
wrapping `/nix/store/3py6mkd2sw5kgfcj61pqm8i17gqp4fgf-MAVProxy-1.8.74/bin/mavpicviewer.py&#x27;...
Rewriting #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 to #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12
wrapping `/nix/store/3py6mkd2sw5kgfcj61pqm8i17gqp4fgf-MAVProxy-1.8.74/bin/mavproxy.py&#x27;...
Rewriting #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 to #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12
wrapping `/nix/store/3py6mkd2sw5kgfcj61pqm8i17gqp4fgf-MAVProxy-1.8.74/bin/mp_slipmap.py&#x27;...
Rewriting #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 to #!/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12
wrapping `/nix/store/3py6mkd2sw5kgfcj61pqm8i17gqp4fgf-MAVProxy-1.8.74/bin/mp_tile.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `MAVProxy` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/3py6mkd2sw5kgfcj61pqm8i17gqp4fgf-MAVProxy-1.8.74/bin/MAVProxy was not found, or is not an executable</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mavproxy
- mavproxy.dist

---

Error logs: `aarch64-linux`

mavproxy
<pre>patching script interpreter paths in /nix/store/0kr605qm06wiywwlc6p2hihlr9mrgdjc-MAVProxy-1.8.74-dist
Rewriting #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13 to #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12
wrapping `/nix/store/v0jbdrr7c1n1m214ijyy9q5nmwajfjlz-MAVProxy-1.8.74/bin/MAVExplorer.py&#x27;...
Rewriting #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13 to #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12
wrapping `/nix/store/v0jbdrr7c1n1m214ijyy9q5nmwajfjlz-MAVProxy-1.8.74/bin/mavflightview.py&#x27;...
Rewriting #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13 to #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12
wrapping `/nix/store/v0jbdrr7c1n1m214ijyy9q5nmwajfjlz-MAVProxy-1.8.74/bin/mavpicviewer.py&#x27;...
Rewriting #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13 to #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12
wrapping `/nix/store/v0jbdrr7c1n1m214ijyy9q5nmwajfjlz-MAVProxy-1.8.74/bin/mavproxy.py&#x27;...
Rewriting #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13 to #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12
wrapping `/nix/store/v0jbdrr7c1n1m214ijyy9q5nmwajfjlz-MAVProxy-1.8.74/bin/mp_slipmap.py&#x27;...
Rewriting #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13 to #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12
wrapping `/nix/store/v0jbdrr7c1n1m214ijyy9q5nmwajfjlz-MAVProxy-1.8.74/bin/mp_tile.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `MAVProxy` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/v0jbdrr7c1n1m214ijyy9q5nmwajfjlz-MAVProxy-1.8.74/bin/MAVProxy was not found, or is not an executable</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mavproxy
- mavproxy.dist

---

Error logs: `x86_64-darwin`

mavproxy
<pre>Rewriting #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/bin/python3.13 to #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12
wrapping `/nix/store/6k4szahll5iic054zdjnllfvlxsxhpz4-MAVProxy-1.8.74/bin/mp_tile.py&#x27;...
Rewriting #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/bin/python3.13 to #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12
wrapping `/nix/store/6k4szahll5iic054zdjnllfvlxsxhpz4-MAVProxy-1.8.74/bin/mavflightview.py&#x27;...
Rewriting #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/bin/python3.13 to #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12
wrapping `/nix/store/6k4szahll5iic054zdjnllfvlxsxhpz4-MAVProxy-1.8.74/bin/MAVExplorer.py&#x27;...
Rewriting #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/bin/python3.13 to #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12
wrapping `/nix/store/6k4szahll5iic054zdjnllfvlxsxhpz4-MAVProxy-1.8.74/bin/mavproxy.py&#x27;...
Rewriting #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/bin/python3.13 to #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12
wrapping `/nix/store/6k4szahll5iic054zdjnllfvlxsxhpz4-MAVProxy-1.8.74/bin/mp_slipmap.py&#x27;...
Rewriting #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/bin/python3.13 to #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12
wrapping `/nix/store/6k4szahll5iic054zdjnllfvlxsxhpz4-MAVProxy-1.8.74/bin/mavpicviewer.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 1 minutes 46 seconds
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `MAVProxy` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/6k4szahll5iic054zdjnllfvlxsxhpz4-MAVProxy-1.8.74/bin/MAVProxy was not found, or is not an executable</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mavproxy
- mavproxy.dist

---

Error logs: `aarch64-darwin`

mavproxy
<pre>patching script interpreter paths in /nix/store/m002ksqm80g23qdivn13vp2pwv3m22dk-MAVProxy-1.8.74-dist
Rewriting #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 to #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12
wrapping `/nix/store/qr1mkr5pw0c90aqi2ycibwk4in1jcl1s-MAVProxy-1.8.74/bin/mp_tile.py&#x27;...
Rewriting #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 to #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12
wrapping `/nix/store/qr1mkr5pw0c90aqi2ycibwk4in1jcl1s-MAVProxy-1.8.74/bin/mavflightview.py&#x27;...
Rewriting #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 to #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12
wrapping `/nix/store/qr1mkr5pw0c90aqi2ycibwk4in1jcl1s-MAVProxy-1.8.74/bin/MAVExplorer.py&#x27;...
Rewriting #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 to #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12
wrapping `/nix/store/qr1mkr5pw0c90aqi2ycibwk4in1jcl1s-MAVProxy-1.8.74/bin/mavproxy.py&#x27;...
Rewriting #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 to #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12
wrapping `/nix/store/qr1mkr5pw0c90aqi2ycibwk4in1jcl1s-MAVProxy-1.8.74/bin/mp_slipmap.py&#x27;...
Rewriting #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 to #!/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12
wrapping `/nix/store/qr1mkr5pw0c90aqi2ycibwk4in1jcl1s-MAVProxy-1.8.74/bin/mavpicviewer.py&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `MAVProxy` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/qr1mkr5pw0c90aqi2ycibwk4in1jcl1s-MAVProxy-1.8.74/bin/MAVProxy was not found, or is not an executable</pre>
