From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Wed, 09 Sep 2026 19:56:30 +0000
Message-ID: <560589.c5607877277@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5607877277
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Unsloth diagnostics phase log
diag_schema=1
flow=install
segment_index=1
started_at_ms=1788980582666
attempt_id=install-1788980582666-2
--- log ---
[1788980582667][meta] Using script: /nix/store/f9x1d9a47ak21xdy61c4c4cw6j4wkm03-unsloth-desktop-unwrapped-0.1.806-beta/usr/lib/Unsloth/install.sh
[1788980582705][stdout] 
[1788980582705][stdout]   🦥 Unsloth Studio Installer
[1788980582713][stdout]   ────────────────────────────────────────────────────
[1788980582713][stdout] 
[1788980582713][stdout] [TAURI:STEP] Detecting platform
[1788980582713][stdout]   platform       linux
[1788980582713][stdout] [TAURI:DIAG] diag_schema=1 platform=linux arch=x86_64 python_version=3.13 skip_torch=false mac_intel=false gpu_branch=unknown torch_index_family=none
[1788980582713][stdout] [TAURI:STEP] Checking system dependencies
[1788980582721][stdout]   deps           using prebuilt llama.cpp (missing: cmake libcurl4-openssl-dev)
[1788980582721][stdout]                  Not required to run: Unsloth downloads a prebuilt inference engine.
[1788980582721][stdout] [TAURI:STEP] Installing uv package manager
[1788980582757][stdout] [TAURI:STEP] Creating virtual environment
[1788980582758][stdout]   venv           creating Python 3.13 virtual environment
[1788980582758][stdout]                  /home/wyndon/.unsloth/studio/unsloth_studio
[1788980582767][stderr] [TAURI:OUTPUT_CLEAR] create venv
[1788980582852][stdout] [TAURI:ERROR_CLEAR] create venv recovered
[1788980582852][stderr] [TAURI:ERROR_CLEAR] create venv recovered
[1788980582912][stdout]   venv           using environment
[1788980582912][stdout]                  /home/wyndon/.unsloth/studio/unsloth_studio
[1788980583049][stdout] [TAURI:DIAG] diag_schema=1 platform=linux arch=x86_64 python_version=3.13 skip_torch=false mac_intel=false gpu_branch=cuda torch_index_family=cu130
[1788980583071][stdout]   gpu            NVIDIA GPU detected
[1788980583071][stdout] [TAURI:STEP] Installing PyTorch
[1788980583072][stdout]                  installing PyTorch (https://download.pytorch.org/whl/cu130)...
[1788980583076][stderr] [TAURI:OUTPUT_CLEAR] install PyTorch
[1788980584977][stdout] [TAURI:ERROR_CLEAR] install PyTorch recovered
[1788980584977][stderr] [TAURI:ERROR_CLEAR] install PyTorch recovered
[1788980584979][stdout] [TAURI:STEP] Installing Unsloth
[1788980584980][stdout]                  installing unsloth (this may take a few minutes)...
[1788980585080][stderr] [TAURI:OUTPUT_CLEAR] install unsloth
[1788980596200][stdout] [TAURI:ERROR_CLEAR] install unsloth recovered
[1788980596200][stderr] [TAURI:ERROR_CLEAR] install unsloth recovered
[1788980596335][stdout]   unsloth        2026.9.4 installed
[1788980601263][stdout] [TAURI:STEP] Running Unsloth setup
[1788980601306][stdout]   setup          running unsloth studio update...
[1788980601314][stdout] 
[1788980601314][stdout]   🦥 Unsloth Studio Setup
[1788980601314][stdout]   ────────────────────────────────────────────────────
[1788980601332][stdout]                  cleared stale WebView caches (ai.unsloth.studio); settings and data kept
[1788980601338][stdout]   frontend       bundled (Tauri)
[1788980601692][stdout]   node           v24.19.0 | npm 11.17.0 (system)
[1788980601692][stdout]   frontend       up to date
[1788980713993][stdout]   deps           [=-------------------]  1/16  pip bootstrap         deps           [==------------------]  2/16  torch check (cuda)    deps           [===-----------------]  3/16  unsloth extras        deps           [=====---------------]  4/16  extra codecs          deps           [======--------------]  5/16  dependency overrides
[1788980715663][stdout]                  torch 2.11.0+cu130 detected -- installing torchao==0.17.0 from
[1788980715663][stdout]                  https://download.pytorch.org/whl/cu130
[1788980952611][stdout]   deps           [=======-------------]  6/16  triton kernels        deps           [========------------]  7/16  flash-attn            deps           [==========----------]  8/16  studio deps           deps           [===========---------]  9/16  anyio check           deps           [============--------] 10/16  data designer deps    deps           [=============-------] 11/16  data designer         deps           [===============-----] 12/16  local plugin          deps           [================----] 13/16  diffusers pin         deps           [=================---] 14/16  finalizing            deps           [==================--] 15/16  torch final (cuda)    deps           [====================] 16/16  torchcodec          
[1788981062541][stdout]    torch 2.11.0+cu130 detected -- installing torchcodec>=0.11.0,<0.12.0 from https://download.pytorch.org/whl/cu130
[1788981062542][stdout]   deps           installed
[1788981070180][stdout]   transformers   5.3.0 pre-installed
[1788981074753][stdout]   transformers   5.5.0 pre-installed
[1788981079402][stdout]   transformers   5.10.2 pre-installed
[1788981079430][stdout]   gpu            NVIDIA GPU detected
[1788981079444][stdout]                  installing prebuilt llama.cpp...
[1788981191646][stdout]   llama.cpp      prebuilt installed and validated
[1788981191675][stdout]                  installed release: unslothai/llama.cpp@b10840-mix-d5c17a0 (tag b10840) -- cuda backend
[1788981193465][stdout]   whisper.cpp    prebuilt installed
[1788981193466][stdout]   ────────────────────────────────────────────────────
[1788981193466][stdout]   Unsloth Studio Installed
[1788981193466][stdout]   ────────────────────────────────────────────────────
[1788981193466][stdout]   launch         unsloth studio -p 8888
[1788981193466][stdout]                  (add -H 0.0.0.0 for LAN / cloud access; exposes the raw port only, not a public URL)
[1788981193466][stdout]                  (add -H 0.0.0.0 --cloudflare for a public Cloudflare HTTPS link, or --secure to keep the raw port private; anyone with the API key can run code)
[1788981193466][stdout] 
[1788981193467][stdout] [TAURI:ERROR_CLEAR] studio setup completed
[1788981193467][stderr] [TAURI:ERROR_CLEAR] studio setup completed
[1788981193470][stdout] [TAURI:DONE]
```
```
Package                         Version
------------------------------- ------------
absl-py                         2.5.0
accelerate                      1.15.0
aiofile                         3.12.3
aiohappyeyeballs                2.7.1
aiohttp                         3.14.3
aiosignal                       1.4.0
annotated-doc                   0.0.5
annotated-types                 0.8.0
antlr4-python3-runtime          4.9.3
anyascii                        0.3.3
anyio                           4.13.0
argbind                         0.3.9
attrs                           26.1.0
audioop-lts                     0.2.2
audioread                       3.1.0
Authlib                         1.8.0
av                              15.1.0
beartype                        0.22.9
bitsandbytes                    0.50.2
boto3                           1.43.90
botocore                        1.43.90
brotli                          1.2.0
cachetools                      7.1.8
caio                            0.12.4
certifi                         2026.7.22
cffi                            2.1.1
chardet                         5.2.0
charset-normalizer              3.5.1
click                           8.5.0
cloudpickle                     3.1.2
cobble                          0.1.4
colorama                        0.4.6
contourpy                       1.3.3
cryptography                    50.0.1
cuda-bindings                   13.3.1
cuda-pathfinder                 1.6.0
cuda-toolkit                    13.0.2
cut-cross-entropy               25.1.1
cycler                          0.12.1
cyclopts                        4.25.2
data-designer                   0.5.4
data-designer-config            0.5.4
data-designer-engine            0.5.4
data-designer-github-repo-seed  0.1.0
data-designer-unstructured-seed 0.1.0
datasets                        4.3.0
ddgs                            9.14.4
decorator                       5.3.1
descript-audio-codec            1.0.0
descript-audiotools             0.7.2
diceware                        1.0.1
diff_cover                      10.5.1
diffusers                       0.40.0
dill                            0.4.0
distro                          1.9.0
dnspython                       2.8.0
docstring_parser                0.18.0
duckdb                          1.5.5
einops                          0.8.2
einx                            0.4.3
email-validator                 2.3.0
exceptiongroup                  1.3.1
fake-useragent                  2.2.0
Faker                           20.1.0
fastapi                         0.141.1
fastmcp                         3.4.7
fastmcp-slim                    3.4.7
ffmpy                           1.0.0
filelock                        3.32.3
fire                            0.7.1
flash_attn                      2.8.1
flatbuffers                     25.12.19
flatten-dict                    0.5.0
fonttools                       4.64.0
frozendict                      2.4.7
frozenlist                      1.8.0
fsspec                          2025.9.0
ftfy                            6.3.1
gguf                            0.19.0
griffelib                       2.3.0
grpcio                          1.83.1
h11                             0.16.0
h2                              4.4.1
hf_transfer                     0.1.9
hf-xet                          1.6.0
hpack                           4.2.0
httpcore                        1.0.9
httpcore2                       2.12.0
httpx                           0.28.1
httpx-retries                   0.6.0
httpx-sse                       0.4.3
httpx2                          2.12.0
huggingface_hub                 1.30.0
hyperframe                      6.1.0
idna                            3.19
importlib_metadata              9.0.1
importlib_resources             7.1.0
inflect                         7.5.0
iniconfig                       2.3.0
jaraco.classes                  3.4.0
jaraco.context                  6.1.2
jaraco.functools                4.6.0
jeepney                         0.9.0
Jinja2                          3.1.6
jiter                           0.16.0
jiwer                           4.0.0
jmespath                        1.1.0
joblib                          1.6.0
joserfc                         1.7.5
json_repair                     0.63.4
jsonpath_rust_bindings          1.1.1
jsonref                         1.1.0
jsonschema                      4.26.0
jsonschema-path                 0.5.0
jsonschema-specifications       2025.9.1
julius                          0.2.8
kernels                         0.12.1
keyring                         25.7.0
kiwisolver                      1.5.1
lazy-loader                     0.5
librosa                         0.11.0
llvmlite                        0.49.0
loguru                          0.7.3
lxml                            6.1.3
mammoth                         1.12.1
Markdown                        3.10.3
markdown-it-py                  4.2.0
markdown2                       2.5.5
marko                           2.2.4
MarkupSafe                      3.0.3
matplotlib                      3.10.9
mcp                             1.30.0
mdurl                           0.1.2
mecab                           0.996.13
more-itertools                  11.1.0
mpmath                          1.3.0
msgpack                         1.2.2
msgspec                         0.21.1
multidict                       6.8.0
multiprocess                    0.70.16
nest-asyncio                    1.6.0
networkx                        3.6.1
numba                           0.67.0
numpy                           2.5.2
nvidia-cublas                   13.1.0.3
nvidia-cuda-cupti               13.0.85
nvidia-cuda-nvrtc               13.0.88
nvidia-cuda-runtime             13.0.96
nvidia-cudnn-cu13               9.19.0.56
nvidia-cufft                    12.0.0.61
nvidia-cufile                   1.15.1.6
nvidia-curand                   10.4.0.35
nvidia-cusolver                 12.0.4.66
nvidia-cusparse                 12.6.3.3
nvidia-cusparselt-cu13          0.8.0
nvidia-nccl-cu13                2.28.9
nvidia-npp                      13.2.0.35
nvidia-nvjitlink                13.0.88
nvidia-nvshmem-cu13             3.4.5
nvidia-nvtx                     13.0.85
omegaconf                       2.3.1
openai                          3.2.0
openai-whisper                  20250625
openapi-pydantic                0.5.1
opentelemetry-api               1.44.0
packaging                       26.3
pandas                          2.3.3
pathable                        0.6.0
pathspec                        1.1.1
peft                            0.18.1
pillow                          12.3.0
pip                             26.2.1
platformdirs                    4.11.8
pluggy                          1.6.0
pooch                           1.9.0
primp                           2.0.0
prompt_toolkit                  3.0.53
propcache                       0.5.2
protobuf                        7.36.1
psutil                          7.2.2
py-key-value-aio                0.4.5
pyarrow                         23.0.1
pycparser                       3.0
pydantic                        2.13.4
pydantic_core                   2.46.4
pydantic-settings               2.15.0
Pygments                        2.21.0
PyJWT                           2.13.0
pyloudnorm                      0.2.0
PyMuPDF                         1.27.2.3
pymupdf4llm                     0.3.4
pyparsing                       3.3.2
pyperclip                       1.11.0
pystoi                          0.4.1
pytest                          9.1.1
python-dateutil                 2.9.0.post0
python-docx                     1.2.0
python-dotenv                   1.2.3
python-json-logger              3.3.0
python-multipart                0.0.32
pytorch_tokenizers              1.4.1
pytz                            2026.3.post1
PyYAML                          6.0.3
randomname                      0.2.1
RapidFuzz                       3.14.6
referencing                     0.37.0
regex                           2026.9.3
requests                        2.34.2
rich                            15.0.0
rich-rst                        2.1.0
rpds-py                         2026.6.3
ruff                            0.16.6
s3transfer                      0.19.2
safetensors                     0.8.0
scikit-learn                    1.7.1
scipy                           1.18.1
SecretStorage                   3.5.0
sentence-transformers           5.2.0
sentencepiece                   0.2.2
setuptools                      78.1.0
shellingham                     1.5.4
six                             1.17.0
snac                            1.2.1
sniffio                         1.3.1
socksio                         1.0.0
soundfile                       0.14.0
soxr                            1.1.0
sqlfluff                        3.5.0
sqlite-vec                      0.1.9
sse-starlette                   3.4.11
standard-aifc                   3.13.0
standard-chunk                  3.13.0
standard-sunau                  3.13.0
starlette                       1.6.0
structlog                       26.1.0
sympy                           1.14.0
tabulate                        0.10.0
tblib                           3.2.2
tensorboard                     2.21.0
tensorboard-data-server         0.7.2
termcolor                       3.3.0
threadpoolctl                   3.6.0
tiktoken                        0.13.0
timm                            1.0.28
tokenizers                      0.22.2
torch                           2.11.0+cu130
torch_c_dlpack_ext              0.1.5
torch-stoi                      0.2.3
torchao                         0.17.0+cu130
torchaudio                      2.11.0+cu130
torchcodec                      0.11.1+cu130
torchvision                     0.26.0+cu130
tqdm                            4.70.0
transformers                    5.5.0
triton                          3.6.0
triton_kernels                  1.0.0
trl                             0.23.1
truststore                      0.10.4
typeguard                       4.6.0
typer                           0.27.1
typing_extensions               4.16.0
typing-inspection               0.4.4
tyro                            1.0.16
tzdata                          2026.3
uncalled-for                    0.4.0
unsloth                         2026.9.4
unsloth_zoo                     2026.9.3
urllib3                         2.7.0
uroman                          1.3.1.1
uvicorn                         0.52.1
watchfiles                      1.2.0
wcwidth                         0.8.3
websockets                      17.1
Werkzeug                        3.1.8
wheel                           0.48.0
xformers                        0.0.35
xxhash                          4.0.1
yarl                            1.24.5
zipp                            4.1.0
```
