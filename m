From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Thu, 20 Nov 2025 00:38:00 +0000
Message-ID: <461605.c3555225122@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3555225122
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From
```
Nov 19 19:34:34 racecar open-webui[938132]: │ /nix/store/2sh3k05lf61lr2h167hf2918zwn0xy6x-open-webui-0.6.36/lib/python3.13 │
Nov 19 19:34:34 racecar open-webui[938132]: │ /site-packages/open_webui/routers/knowledge.py:14 in <module>                │
Nov 19 19:34:34 racecar open-webui[938132]: │                                                                              │
Nov 19 19:34:34 racecar open-webui[938132]: │    11 )                                                                      │
Nov 19 19:34:34 racecar open-webui[938132]: │    12 from open_webui.models.files import Files, FileModel, FileMetadataResp │
Nov 19 19:34:34 racecar open-webui[938132]: │    13 from open_webui.retrieval.vector.factory import VECTOR_DB_CLIENT       │
Nov 19 19:34:34 racecar open-webui[938132]: │ ❱  14 from open_webui.routers.retrieval import (                             │
Nov 19 19:34:34 racecar open-webui[938132]: │    15 │   process_file,                                                      │
Nov 19 19:34:34 racecar open-webui[938132]: │    16 │   ProcessFileForm,                                                   │
Nov 19 19:34:34 racecar open-webui[938132]: │    17 │   process_files_batch,                                               │
Nov 19 19:34:34 racecar open-webui[938132]: │                                                                              │
Nov 19 19:34:34 racecar open-webui[938132]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │            Files = <open_webui.models.files.FilesTable object at         │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │                    0x7f6bc3488d70>                                       │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │       Knowledges = <open_webui.models.knowledge.KnowledgeTable object at │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │                    0x7f6bc0acd010>                                       │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             List = typing.List                                           │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │          logging = <module 'logging' from                                │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │                    '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │         Optional = typing.Optional                                       │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │           status = <module 'starlette.status' from                       │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │                    '/nix/store/h26l0x4381ffybg4jlx5n11zs2hcda2i-python3… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │ VECTOR_DB_CLIENT = <open_webui.retrieval.vector.dbs.chroma.ChromaClient  │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │                    object at 0x7f6bc0bbcc20>                             │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
Nov 19 19:34:34 racecar open-webui[938132]: │                                                                              │
Nov 19 19:34:34 racecar open-webui[938132]: │ /nix/store/2sh3k05lf61lr2h167hf2918zwn0xy6x-open-webui-0.6.36/lib/python3.13 │
Nov 19 19:34:34 racecar open-webui[938132]: │ /site-packages/open_webui/routers/retrieval.py:31 in <module>                │
Nov 19 19:34:34 racecar open-webui[938132]: │                                                                              │
Nov 19 19:34:34 racecar open-webui[938132]: │     28 import tiktoken                                                       │
Nov 19 19:34:34 racecar open-webui[938132]: │     29                                                                       │
Nov 19 19:34:34 racecar open-webui[938132]: │     30                                                                       │
Nov 19 19:34:34 racecar open-webui[938132]: │ ❱   31 from langchain.text_splitter import RecursiveCharacterTextSplitter, T │
Nov 19 19:34:34 racecar open-webui[938132]: │     32 from langchain_text_splitters import MarkdownHeaderTextSplitter       │
Nov 19 19:34:34 racecar open-webui[938132]: │     33 from langchain_core.documents import Document                         │
Nov 19 19:34:34 racecar open-webui[938132]: │     34                                                                       │
Nov 19 19:34:34 racecar open-webui[938132]: │                                                                              │
Nov 19 19:34:34 racecar open-webui[938132]: │ ╭───────────────────────────────── locals ─────────────────────────────────╮ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │   asyncio = <module 'asyncio' from                                       │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │  Iterator = typing.Iterator                                              │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │      json = <module 'json' from                                          │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │      List = typing.List                                                  │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │   logging = <module 'logging' from                                       │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │ mimetypes = <module 'mimetypes' from                                     │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │  Optional = typing.Optional                                              │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │        os = <module 'os' (frozen)>                                       │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │        re = <module 're' from                                            │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │  Sequence = typing.Sequence                                              │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │    shutil = <module 'shutil' from                                        │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │    status = <module 'starlette.status' from                              │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/h26l0x4381ffybg4jlx5n11zs2hcda2i-python3.13-sta… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │  tiktoken = <module 'tiktoken' from                                      │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/4la5k7rymwqp9ba9hgz7an85v5c3zs3l-python3.13-tik… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │     Union = typing.Union                                                 │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │      uuid = <module 'uuid' from                                          │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ │             '/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9… │ │
Nov 19 19:34:34 racecar open-webui[938132]: │ ╰──────────────────────────────────────────────────────────────────────────╯ │
Nov 19 19:34:34 racecar open-webui[938132]: ╰──────────────────────────────────────────────────────────────────────────────╯
Nov 19 19:34:34 racecar open-webui[938132]: ModuleNotFoundError: No module named 'langchain.text_splitter'
Nov 19 19:34:34 racecar systemd[1]: open-webui.service: Main process exited, code=exited, status=1/FAILUR
```
```
Nov 19 19:34:34 racecar open-webui[938132]: │ ❱   31 from langchain.text_splitter import RecursiveCharacterTextSplitter, T │
Nov 19 19:34:34 racecar open-webui[938132]: │     32 from langchain_text_splitters import MarkdownHeaderTextSplitter       │
```
`text_splitter`, singular form...
